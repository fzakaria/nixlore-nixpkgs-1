From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tunefish
Date: Tue, 14 Jan 2025 20:03:13 +0000
Message-ID: <373834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373834
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Install tunefish via whichever mechanism.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/284954575

### Relevant log output

```console
error: builder for '/nix/store/13b9qp1s8x4y3yyhhzzfviwbvmjl9kk6-tunefish-unstable-2020-08-13.drv' failed with exit code 2;
       last 25 log lines:
       >       | ^
       > /nix/store/k18p1ir7r8hg2jrz1w7aiafs8vda3rpp-webkitgtk-2.46.5+abi=4.0-dev/include/webkitgtk-4.0/webkit/WebKitDefines.h:46:45: note: expanded from macro 'WEBKIT_DEPRECATED_FOR'
       >    46 | #define WEBKIT_DEPRECATED_FOR(f) WEBKIT_API G_DEPRECATED_FOR(f)
       >       |                                             ^
       > /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gmacros.h:1277:44: note: expanded from macro 'G_DEPRECATED_FOR'
       >  1277 | #define G_DEPRECATED_FOR(f) __attribute__((__deprecated__("Use '" #f "' instead")))
       >       |                                            ^
       > In file included from ../../JuceLibraryCode/include_juce_gui_extra.cpp:9:
       > In file included from ../../../../thirdparty/JUCE/modules/juce_gui_extra/juce_gui_extra.cpp:140:
       > ../../../../thirdparty/JUCE/modules/juce_gui_extra/native/juce_linux_X11_WebBrowserComponent.cpp:350:41: warning: 'webkit_navigation_policy_decision_get_frame_name' is deprecated: Use 'webkit_navigation_policy_decision_get_navigation_action' instead [-Wdeprecated-declarations]
       >   350 |                 const char* frameName = webkit_navigation_policy_decision_get_frame_name (navigationDecision);
       >       |                                         ^
       > /nix/store/k18p1ir7r8hg2jrz1w7aiafs8vda3rpp-webkitgtk-2.46.5+abi=4.0-dev/include/webkitgtk-4.0/webkit/WebKitNavigationPolicyDecision.h:69:1: note: 'webkit_navigation_policy_decision_get_frame_name' has been explicitly marked deprecated here
       >    69 | WEBKIT_DEPRECATED_FOR(webkit_navigation_policy_decision_get_navigation_action) const gchar *
       >       | ^
       > /nix/store/k18p1ir7r8hg2jrz1w7aiafs8vda3rpp-webkitgtk-2.46.5+abi=4.0-dev/include/webkitgtk-4.0/webkit/WebKitDefines.h:46:45: note: expanded from macro 'WEBKIT_DEPRECATED_FOR'
       >    46 | #define WEBKIT_DEPRECATED_FOR(f) WEBKIT_API G_DEPRECATED_FOR(f)
       >       |                                             ^
       > /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gmacros.h:1277:44: note: expanded from macro 'G_DEPRECATED_FOR'
       >  1277 | #define G_DEPRECATED_FOR(f) __attribute__((__deprecated__("Use '" #f "' instead")))
       >       |                                            ^
       > 2 warnings generated.
       > 2 warnings generated.
       > 1 warning generated.
       > make: Leaving directory '/build/source/src/tunefish4/Builds/LinuxMakefile'
       For full logs, run 'nix log /nix/store/13b9qp1s8x4y3yyhhzzfviwbvmjl9kk6-tunefish-unstable-2020-08-13.drv'.
```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250113.9abb87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7hw19rbs6p20l2gxbf13la04pcs2znmz-source`
```

### Notify maintainers

@orivej 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/373834
