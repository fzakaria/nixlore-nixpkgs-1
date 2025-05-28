From: "gromif" <gromif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio: native library (linux-x86-64/libsecret-1.so) not found in resource path
Date: Wed, 28 May 2025 16:30:07 +0000
Message-ID: <411788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411788
X-GitHub-Login: gromif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I try to save the git credentials, Android Studio fails because the `libsecret-1.so` native library isn't in the PATH.

### Steps to reproduce

1. Open Android Studio from a terminal.
2. Navigate to Settings -> Appearance & Behaviour -> System Settings -> Passwords
3. Select the _In native keychain_ and click Apply.
4. Observe the logs.

### Expected behaviour

The native keyring should work.

### Screenshots

![Image](https://github.com/user-attachments/assets/69caa8d3-8005-4cfc-ac0f-dfe5f51f18cf)

### Relevant log output

```console
2025-05-28 16:11:53,850 [   3081] SEVERE - #c.i.c.PasswordSafeSettings - Unable to load library 'secret-1':
libsecret-1.so: cannot open shared object file: No such file or directory
libsecret-1.so: cannot open shared object file: No such file or directory
Native library (linux-x86-64/libsecret-1.so) not found in resource path (/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/platform-loader.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/util-8.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/util.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/util_rt.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/opentelemetry.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/app.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/stats.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/jps-model.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/external-system-rt.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/rd.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/bouncy-castle.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/protobuf.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/intellij-test-discovery.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/forms_rt.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/lib.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/externalProcess-rt.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/groovy.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/annotations.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/idea_rt.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/kotlinx-coroutines-slf4j-1.8.0-intellij.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/nio-fs.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/resources.jar:/nix/store/6mb4faggyv1q3avfjqv2rx7qb08418a1-android-studio-stable-2024.3.2.14-unwrapped/lib/trove.jar)
java.lang.UnsatisfiedLinkError: Unable to load library 'secret-1':
libsecret-1.so: cannot open shared object file: No such file or directory
```

### Additional context

It works if I add the correct path to the variable:
`env LD_LIBRARY_PATH="/nix/store/x8c7sj6qnmlwsi64707yjx3fn0njbc21-libsecret-0.21.7/lib" android-studio`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250527.4faa5f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/7z0c39jdpwfp86vbibi8q2l0pa22y77s-source`

### Notify maintainers

@alapshin 
@adrian-gierakowski 
@hadilq 
@JohnRTitor 
@numinit 
@RossComputerGuy 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411788
