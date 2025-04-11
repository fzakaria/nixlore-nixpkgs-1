From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemtap: Kernel version 6.6.85 is outside tested range 2.6.32 ... 6.6-rc1
Date: Fri, 11 Apr 2025 03:02:48 +0000
Message-ID: <397859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397859
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I have a [flake](https://github.com/ElrohirGT/ConfigurationFiles) with all my NixOS configuration.

When I tried enabling the systemtap module:
```nix
programs.systemtap.enable = true;
```

I ran nixos-rebuild and rebooted the system. Then I tried running the following `stp` script with:

```bash
sudo stap profiler.stp
```

```stp
probe timer.profile{
	printf("Proceso: %s\n", execname())
	printf("ID del proceso: %d\n", pid())
}
```

But it fails to even compile and the error it gives is that my kernel version is outside the tested range? Even though I'm using the defined module and by the definition of it, it's using the same kernel I have installed on my system.

```
In file included from /nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/runtime.h:26,
                 from /tmp/stapPmfD7v/stap_8355d83324cea8d9fa8dcc90945da44b_2280_src.c:22:
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/stp_task_work.c: In function ‘stp_task_work_cancel’:
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/stp_task_work.c:13:123: error: passing argument 2 of ‘(bool (*)(struct task_struct *, struct callback_head *)
)kallsyms_task_work_cancel’ from incompatible pointer type [-Werror=incompatible-pointer-types]
   13 | #define task_work_cancel(a,b) ibt_wrapper(struct callback_head *, (* (task_work_cancel_fn)kallsyms_task_work_cancel)((a), (b)))
      |                                                                                                                           ^~~
      |                                                                                                                           |
      |                                                                                                                           task_work_func_t {aka void (*)(struct callback_head *)}
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/linux/runtime.h:298:21: note: in definition of macro ‘ibt_wrapper’
  298 |   rettype retval = (function);                  \
      |                     ^~~~~~~~
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/stp_task_work.c:107:17: note: in expansion of macro ‘task_work_cancel’
  107 |         twork = task_work_cancel(task, func);
      |                 ^~~~~~~~~~~~~~~~
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/stp_task_work.c:13:123: note: expected ‘struct callback_head *’ but argument is of type ‘task_work_func_t’ {a
ka ‘void (*)(struct callback_head *)’}
   13 | #define task_work_cancel(a,b) ibt_wrapper(struct callback_head *, (* (task_work_cancel_fn)kallsyms_task_work_cancel)((a), (b)))
      |                                                                                                                           ^~~
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/linux/runtime.h:298:21: note: in definition of macro ‘ibt_wrapper’
  298 |   rettype retval = (function);                  \
      |                     ^~~~~~~~
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/stp_task_work.c:107:17: note: in expansion of macro ‘task_work_cancel’
  107 |         twork = task_work_cancel(task, func);
      |                 ^~~~~~~~~~~~~~~~
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/linux/runtime.h:298:20: error: incompatible types when initializing type ‘struct callback_head *’ using type
‘bool’ {aka ‘_Bool’}
  298 |   rettype retval = (function);                  \
      |                    ^
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/stp_task_work.c:13:31: note: in expansion of macro ‘ibt_wrapper’
   13 | #define task_work_cancel(a,b) ibt_wrapper(struct callback_head *, (* (task_work_cancel_fn)kallsyms_task_work_cancel)((a), (b)))
      |                               ^~~~~~~~~~~
/nix/store/vh4hdb0smf4ln4dhfv7qi4m2m7phyd0r-systemtap-5.0a/share/systemtap/runtime/stp_task_work.c:107:17: note: in expansion of macro ‘task_work_cancel’
  107 |         twork = task_work_cancel(task, func);
      |                 ^~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[1]: *** [/nix/store/1m30avig6lpzs4yqd9bpxyzkf3szhdwb-linux-6.6.85-dev/lib/modules/6.6.85/source/scripts/Makefile.build:243: /tmp/stapPmfD7v/stap_8355d83324cea8d9fa8dcc90945da44b_2280_src.
o] Error 1
make: *** [/nix/store/1m30avig6lpzs4yqd9bpxyzkf3szhdwb-linux-6.6.85-dev/lib/modules/6.6.85/source/Makefile:1921: /tmp/stapPmfD7v] Error 2
WARNING: kbuild exited with status: 2
Pass 4: compilation failed.  [man error::pass4]
Kernel version 6.6.85 is outside tested range 2.6.32 ... 6.6-rc1
```

### Steps to reproduce

1. Enable systemtap module on NixOS 24.11 and rebuild the system.
2. Copy the simple `stp` script.
3. Try to use systemtap to execute the `stp` script.
4. Fail and cry?

### Expected behaviour

I expected the stap utility to work on my Kernel since it's using the one I have installed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.20250403.bdb9186`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/hvs4if4zly4mp0fhbh86vh208x6fs8fg-source`

### Notify maintainers

(None of the packages have a maintainer, but you're the last one according to git blame, sorry)

@infinisil 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397859
