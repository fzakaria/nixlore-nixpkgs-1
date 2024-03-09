From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.14.0 -> 0.15.1
Date: Sat, 09 Mar 2024 15:04:12 +0000
Message-ID: <293881.c1986879632@nixpkgs.nixlore.dev>
In-Reply-To: <293881@nixpkgs.nixlore.dev>
References: <293881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293881#issuecomment-1986879632
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I rebased this already to get rust 1.76, but the new signing tests are failing. Even when providing the necessary dependencies, e.g. `openssh`, these still fail.

```
--- STDERR:              jj-lib::runner test_ssh_signing::ssh_signing_bad_allowed_signers ---
thread 'test_ssh_signing::ssh_signing_bad_allowed_signers' panicked at lib/tests/test_ssh_signing.rs:145:10:
called `Result::unwrap()` on an `Err` value: Backend(Io(Os { code: 2, kind: NotFound, message: "No such file or directory" }))
```

I can fix the test failures by turning off nextest and setting `checkFlags = [ "--skip=test_ssh_signing" ]`

I'm giving up trying to get this working with nextest. Through a combination of bash arrays, splitting and extra escaping, I can't seem to get the arguments to pass correctly through the nextest setup hook. Using `cargoTestArgs` (since these need to be before the `--` in the [nextest run](https://github.com/NixOS/nixpkgs/blob/9289a0678efadcd95fae82ea8c82318d3a86694a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh#L38) ) we need to set `-E 'not test(/test_ssh_signing/)'`

@thoughtpolice If you're fine with disabling nextest, I can finish this PR. If not, then you're welcome to commit to this PR (if a committer) or I can close this and let you replace it yourself.
