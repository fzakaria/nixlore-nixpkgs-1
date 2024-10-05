From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.hypothesis: elapsed real time driven reproducibility issue
Date: Sat, 05 Oct 2024 20:23:53 +0000
Message-ID: <346728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346728
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While porting nixos to s390x and consequently attempting to build [this package](https://github.com/NixOS/nixpkgs/blob/b8a5117271b7e52bf5ed0cfd496f8a5410e07e68/pkgs/development/python-modules/hypothesis/default.nix) I made a discovery that instantly stood out to me.

As I'm building this as part of a `config.system.build.toplevel` type build run with `--max-jobs 20` my s390 buildserver got under load. This is relevant to this package as I discovered the build to fail when high system load was present and the cpu/io/... scheduler won't dedicate a lot of "time" to this build. The reproducibility is affected trough the following mechanism:

In  the [log.txt](https://github.com/user-attachments/files/17267322/hypo-log.txt) we see 

```
hypothesis.errors.FailedHealthCheck: Data generation is extremely slow: Only produced 7 valid examples in 1.05 seconds (0 invalid ones and 0 exceeded maximum size). Try decreasing size of the data you're generating (with e.g. max_size or max_leaves parameters).
                         count | fraction |    slowest draws (seconds)
  rule:is_not_too_deep |    4  |     53%  |      --   0.088,  0.136,  0.139,  0.196
    rule:none_charge   |    7  |     38%  |   0.001,  0.012,  0.038,  0.127,  0.216
          data         |    7  |      7%  |   0.010,  0.010,  0.010,  0.010,  0.010
      rule:charge      |    1  |      3%  |      --      --      --      --   0.030
See https://hypothesis.readthedocs.io/en/latest/healthchecks.html for more information about this. If you want to disable just this health check, add HealthCheck.too_slow to the suppress_health_check settings for this test.
```

thus `FailedHealthCheck` is triggered by **` Data generation is extremely slow`**

Thus this suggests that as part of the test phase run the perfomance of various operations the library provides is examined, and upon
being **"extremely slow** an error is emitted and the build fails. **"NOTE: this is NOT the result of unavoidable issues such as OOM conditions/storage space issues'**

Whats happening here is that the elapsed real time the operation takes is being examined. Thus the failure of the test and consequently the build itself depens on
how "slow" certain operations are. 

Having re-run the build with less background system load as the other derivations already build **without changing any inputs to the build ofc**  the build succeeded!

From this information I can derive that build failure/success is bound to inherently impure and non reproducible factors in this case the wall-clock time/elapsed real time .

On top of this discovery the log also reveals:

```
See https://hypothesis.readthedocs.io/en/latest/healthchecks.html for more information about this. If you want to disable just this health check, add HealthCheck.too_slow to the suppress_health_check settings for this test.
```

so the hypothesis build process is in fact aware of operations possibly being flagged as `HealthCheck.too_slow   -> "too slow"` and offers the option to raise awareness via making the adequate changes to `suppress_health_check`



## further thoughts/possible fixes:

I think the proper way to go on about this isn't just "suppressing" these sort of "too slow" tests for s390x specifially via an `optional hostplatform.isS390` ... declaration. But rather setting this for **ALL platforms**
as builds in nix should never fail due to such impure factors like the elapsed real time/wall-clock-time a build takes. But rather it should be assumed that every platform/system/builder/... is **"too slow"**. As
the way this issue presents itself it strongly suggests that every platform is affected if for some reason the build performance as in the elapsed real time plays a role in the build process. My s390x is neither
slow nor was there insufficient memory triggering an OOM or such things. This exclusively dependend on the current background system load as re-running the same build with less load succeeded




I just wanted to point out this behavior for people wondering why their build failed in this obscure way and so we can possibly fix this in the future. I may do it myself but I honestly
don't know the build process/environment and would like to first discuss if I'm right regarding my observation and interpretation of this behavior

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346728
