From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump fprintd-tod and libfprintd-tod
Date: Wed, 31 Jul 2024 06:48:45 +0000
Message-ID: <328139.rc1697988966@nixpkgs.nixlore.dev>
In-Reply-To: <328139.rc1697158595@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev> <328139.rc1697158595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139#discussion_r1697988966
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-tod/default.nix b/pkgs/development/libraries/libfprint-tod/default.nix
> @@ -5,9 +5,11 @@
> [...]
>  # for the curious, "tod" means "Touch OEM Drivers" meaning it can load
>  # external .so's.
> -libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [], ... }: let
> -  version = "1.90.7+git20210222+tod1";
> -in  {
> +libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [ ], ... }:
> +let
> +  version = "1.94.7+tod1";

I just tested enrollment and it works for me:

```
~ ❯ sudo fprintd-delete ymatsiuk
found 1 devices
Device at /net/reactivated/Fprint/Device/0
Using device /net/reactivated/Fprint/Device/0
Fingerprints of user ymatsiuk deleted on Goodix Fingerprint Sensor 53xc
~ ❯ sudo fprintd-list ymatsiuk
found 1 devices
Device at /net/reactivated/Fprint/Device/0
Using device /net/reactivated/Fprint/Device/0
User ymatsiuk has no fingers enrolled for Goodix Fingerprint Sensor 53xc.
~ ❯ sudo fprintd-enroll ymatsiuk
Using device /net/reactivated/Fprint/Device/0
Enrolling right-index-finger finger.
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-retry-scan
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-stage-passed
Enroll result: enroll-completed
~ took 15s ❯ sudo fprintd-verify ymatsiuk
Using device /net/reactivated/Fprint/Device/0
Listing enrolled fingers:
 - #0: right-index-finger
Verify started!
Verifying: right-index-finger
Verify result: verify-match (done)
```
