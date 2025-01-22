From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quartus-prime-lite: Unable to load Tk library
Date: Wed, 22 Jan 2025 14:25:48 +0000
Message-ID: <375852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375852
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Impossible to use RTL simulation tool, it won't open a window.
I tried to install [tk-9_0](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=tk+lib) and [tclPackages.tk](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=tk+lib) separately but nothing seems to fix it

### Steps to reproduce

- Run quartus from the terminal
- get a license and add it
- Try Tools > Run simulation tools > RTL simulation

### Expected behaviour

To have a window opening

### Screenshots

_No response_

### Relevant log output
```console
Internal Error: Sub-system: ATCL, File: /quartus/ccl/atcl/atcl_root.cpp, Line: 508
Unable to load Tk library
Stack Trace:
     0x8063: err_report_internal_error(char const*, char const*, char const*, int) + 0x1a (ccl_err)
    0x1a4fe: atcl_init_tk_window(Tcl_Interp*, char const*) + 0xf9 (ccl_atcl)
    0x2f19b: atcl_init_tk + 0xa3 (ccl_atcl)
    0x4753b: TclInvokeStringCommand + 0x7b (tcl8.6)
    0x4bb47: TclNRRunCallbacks + 0x67 (tcl8.6)
    0x4cf29: TclEvalEx + 0x599 (tcl8.6)
    0xf40fe: Tcl_FSEvalFileEx + 0x21e (tcl8.6)
    0xf4246: Tcl_EvalFile + 0x26 (tcl8.6)
    0x1879f: qexe_evaluate_tcl_script(std::string const&) + 0x388 (comp_qexe)
    0x19ecb: qexe_do_tcl(QEXE_FRAMEWORK*, std::string const&, std::string const&, std::list<std::string, std::allocator<std::string> > const&, bool, bool) + 0x7ff (comp_qexe)
    0x1da75: qexe_standard_main(QEXE_FRAMEWORK*, QEXE_OPTION_DEFINITION const**, int, char const**) + 0x51d (comp_qexe)
     0x3a1c: qsh_main(int, char const**) + 0x78 (quartus_sh)
    0x3e5c0: msg_main_thread(void*) + 0x10 (ccl_msg)
     0x5cac: thr_final_wrapper + 0xc (ccl_thr)
    0x3e68a: msg_thread_wrapper(void* (*)(void*), void*) + 0x6e (ccl_msg)
     0xc096: mem_thread_wrapper(void* (*)(void*), void*) + 0x96 (ccl_mem)
     0x91a8: err_thread_wrapper(void* (*)(void*), void*) + 0x27 (ccl_err)
     0x5cef: thr_thread_wrapper + 0x15 (ccl_thr)
    0x4058a: msg_exe_main(int, char const**, int (*)(int, char const**)) + 0xa8 (ccl_msg)
     0xb18f: main + 0x26 (quartus_sh)
    0x2a1fc: __libc_start_call_main + 0x7c (c.so.6)
    0x2a2b9: __libc_start_main + 0x89 (c.so.6)
     0x3669: _start + 0x29 (quartus_sh)

End-trace
```
### Additional context

_No response_

### System metadata
```
~ took 22s
➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`
 ```
### Notify maintainers

@bjornfor
@kwohlfahrt
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375852
