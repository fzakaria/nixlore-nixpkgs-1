From: "SolAstrius" <SolAstrius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davinci-resolve
Date: Sun, 02 Mar 2025 15:25:56 +0000
Message-ID: <386401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386401
X-GitHub-Login: SolAstrius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

  1. Add davinci-resolve to environment.systemPackages in NixOS configuration
  2. Run sudo nixos-rebuild switch

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

Hydra currently errors out with a 500. I can't check it.

### Relevant log output
```console
error: builder for '/nix/store/qngj6araxcam82vzkiyxwbx8m4ai69gn-spidermonkey-128.5.0.drv' failed with exit code 2;
         last 25 log lines:
         > In member function 'void JS::Rooted<T>::registerWithRootLists(JS::RootedListHeads&) [with T = JSString*]',
         >     inlined from 'JS::Rooted<T>::Rooted(const RootingContext&, S&&) [with RootingContext = JSContext*; S = JSString*; T = JSString*]' at
  /build/firefox-128.5.0/obj/dist/include/js/RootingAPI.h:1184:26,
         >     inlined from 'bool NewString(JSContext*, unsigned int, JS::Value*)' at
  /build/firefox-128.5.0/js/src/builtin/TestingFunctions.cpp:3580:49:
         > /build/firefox-128.5.0/obj/dist/include/js/RootingAPI.h:1151:18: warning: storing the address of local variable 'src' in
  '((js::StackRootedBase**)MEM[(struct JSContext * const &)&cx])[6]' []
         >  1151 |     *this->stack = this;
         >       |     ~~~~~~~~~~~~~^~~~~~
         > /build/firefox-128.5.0/js/src/builtin/TestingFunctions.cpp: In function 'bool NewString(JSContext*, unsigned int, JS::Value*)':
         > /build/firefox-128.5.0/js/src/builtin/TestingFunctions.cpp:3580:16: note: 'src' declared here
         >  3580 |   RootedString src(cx, ToString(cx, args.get(0)));
         >       |                ^~~
         > /build/firefox-128.5.0/js/src/builtin/TestingFunctions.cpp:3577:34: note: 'cx' declared here
         >  3577 | static bool NewString(JSContext* cx, unsigned argc, Value* vp) {
         >       |                       ~~~~~~~~~~~^~
         > make[3]: Leaving directory '/build/firefox-128.5.0/obj/js/src'
         > In file included from Unified_cpp_js_src_jit9.cpp:20:
         > /build/firefox-128.5.0/js/src/jit/PerfSpewer.cpp: In constructor 'JS::JitOpcodeDictionary::JitOpcodeDictionary()':
         > /build/firefox-128.5.0/js/src/jit/PerfSpewer.cpp:400:1: note: variable tracking size limit exceeded with '', retrying without
         >   400 | JS::JitOpcodeDictionary::JitOpcodeDictionary() {
         >       | ^~
         > make[3]: Leaving directory '/build/firefox-128.5.0/obj/js/src/jit'
         > make[2]: *** [/build/firefox-128.5.0/config/recurse.mk:72: js/src/jit/target-objects] Error 2
         > make[2]: Leaving directory '/build/firefox-128.5.0/obj'
         > make[1]: *** [/build/firefox-128.5.0/config/recurse.mk:34: compile] Error 2
         > make[1]: Leaving directory '/build/firefox-128.5.0/obj'
         > make: *** [/build/firefox-128.5.0/config/rules.mk:361: default] Error 2

  error: 1 dependencies of derivation '/nix/store/7nnzyam888dhlid15bydhd428bya6f4b-gjs-1.82.1.drv' failed to build
  error: 1 dependencies of derivation '/nix/store/y3njlvy9li0y1w5bxpma8q002dp67l0f-libsecret-0.21.6.drv' failed to build
  error: 1 dependencies of derivation '/nix/store/86w9jwknrqhlasa8cc8ar2vwnkndaiyj-appimage-run-usr-multi.drv' failed to build
  error: 1 dependencies of derivation '/nix/store/4440slyvbwk9anp9gdyhs83v5b3hys69-appimage-run-fhs.drv' failed to build
  error: 1 dependencies of derivation '/nix/store/7czzcskkpskwn62gynid3pifrhf4dzcy-appimage-run-init.drv' failed to build
  error: 1 dependencies of derivation '/nix/store/ql2im681s1dgjy0b6ziwph1x0iwdxl1x-appimage-run.drv' failed to build
  error: 1 dependencies of derivation '/nix/store/5bnc1pq68sbfbbhvd82pwlsd48c91q1l-davinci-resolve-19.1.3.drv' failed to build
  error: 1 dependencies of derivation '/nix/store/615n38nww2xzv7ssnkd4nii7qq3m993x-davinci-resolve-19.1.3.drv' failed to build
```
### Additional context

The issue is in the SpiderMonkey 128.5.0 build process, which is a dependency of DaVinci Resolve through the appimage-run chain. The build fails during compilation with what appears to be a compiler error related to variable tracking.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250227.6313551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source`

### Notify maintainers

@amarshall @jshcmpbll @orivej

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/386401
