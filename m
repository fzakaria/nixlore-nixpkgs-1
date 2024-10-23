From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 01:48:10 +0000
Message-ID: <350395.rc1811646414@nixpkgs.nixlore.dev>
In-Reply-To: <350395.rc1811611151@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.rc1811611151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1811646414
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,189 @@ Some common issues when packaging software for Darwin:
> [...]
> +
> +- Libraries that require a minimum version can propagate an appropriate SDK and `darwinMinVersionHook`. Derivations using that library will automatically use an appropriate SDK and minimum version. Even if the library builds with a newer SDK, it should propagate the minimum supported SDK. Derivations that need a newer SDK can add it to their `buildInputs`.
> +
> +  ```nix
> +  stdenv.mkDerivation {
> +    name = "libfoo-1.2.3";
> +    # ...
> +    buildInputs = [ apple-sdk_15 ]; # Upstream builds with the 15.0 SDK but supports 10.15.

This is attempting to provide a simplified example of what Qt is doing. Qt builds with the 15.0 SDK, but it propagates an older one. The reason for that Darwin uses the linked SDK version to change runtime behavior.

A user-visible feature that is based on linked SDK is automatic dark mode. If your application is linked against the 10.14 SDK, Apple assumes that you did the work to support both light and dark modes. If you didn’t and link it anyway, then your application may look a bit funky or broken depending on the user’s settings

https://developer.apple.com/documentation/appkit/nsappearancecustomization/choosing_a_specific_appearance_for_your_macos_app

> The system assumes that apps linked against the macOS 10.14 or later SDK support both light and dark appearances. You can assign a specific appearance to windows, views, and popovers. You can also disable support for Dark Mode entirely using an `Info.plist` key.

A change in macOS 15 could potentially (if the application is accessing the registers directly instead of via recommended APIs) change application behavior. Certain registers return different values now on M3 and newer chips.

https://developer.apple.com/documentation/macos-release-notes/macos-15-release-notes#Platform

> On Apple Silicon based devices with M3 or later, and A16 Bionic or later, the values returned by reading the `CNTFRQ_EL0` and `CNTVCT_EL0` registers have been updated to 1 GHz, instead of the prior value of 24 MHz. It is still recommended for apps to use libsystem APIs like `mach_absolute_time()` for timekeeping. Your app will not be impacted by this change if it uses Apple’s timekeeping APIs. For compatibility purposes, this change will only be visible when using the SDK associated with this release or later. On macOS, applications running inside a Virtualization.framework VM will continue to receive the legacy behavior.

There have been other changes as well (such as to how certain widgets are rendered or laid out depending on the SDK version), but hopefully those examples help explain the reason for being conservative about SDK version.
