From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sun, 16 Feb 2025 00:32:28 +0000
Message-ID: <360151.c2661164845@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2661164845
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evals locally on x86_64 and on the aarch64-{linux,darwin} community builders while running:

`NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1 NIXPKGS_ALLOW_UNFREE=1 nix-build -A androidenv.androidPkgs.androidsdk`

And things even work on both x86_64-linux and aarch64-darwin!

Though this happens on aarch64-linux:

```
./result/libexec/android-sdk/build-tools/35.0.0/aapt2
-bash: ./result/libexec/android-sdk/build-tools/35.0.0/aapt2: cannot execute binary file: Exec format error
```

Confused, I looked at the repo.json and discovered that the repos misrepresent things like the build-tools as arch "all" and this happens with cmake too but _not_ the NDK :man_facepalming:. No wonder this problem was confusing. It'd probably work with binfmt_misc emulating an x64 machine though.

![Screenshot_20250215_162507](https://github.com/user-attachments/assets/2edb612c-9428-4c75-9bdf-c3ce3e591ae2)

----

And indeed I get warnings on aarch64-linux and Darwin while running:

`NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1 NIXPKGS_ALLOW_UNFREE=1 nix-build -A androidenv.test-suite`

Though the test suite does fail to run there and passes locally, but is also looking for arch-specific packages. The error was super weird on aarch64-linux though, it failed to build in general:

```
error: builder for '/nix/store/c7h9bb9gb9al9s01pjyzdmq46jrpv4k2-android-sdk-cmake-3.6.4111459.drv' failed with exit code 1;
       last 9 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > /nix/store/apz6fmxvk7h8fd5qm4nlnf5xjd19n0zg-stdenv-linux/setup: line 1767: cd: /build/extractedzip-0: No such file or directory
```

This is likely best explained with cmake and the other tools being marked as platform "all" when that is simply not true.

----

I think the combination of this and #379534 will fix the issues we have with updates, I'll rebase it right after this lands. Maybe I'll look into the test issues too, though I'm good with the approach we've come up with in the meantime. In the long term I'll probably do a nixfmt and best-practices pass on all this code since there are certainly some things I'd do differently compared to how androidenv was originally written. But man the Google repos are not helping the cross-arch compatibility here :-(
