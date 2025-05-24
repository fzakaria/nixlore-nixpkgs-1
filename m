From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_OWNERS:_add_more_standard_environment=E2=80=93r?= =?utf-8?q?elated_libraries?=
Date: Sat, 24 May 2025 11:01:28 +0000
Message-ID: <410455.rc2105786849@nixpkgs.nixlore.dev>
In-Reply-To: <410455.rc2105778723@nixpkgs.nixlore.dev>
References: <410455@nixpkgs.nixlore.dev> <410455.rc2105778723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410455#discussion_r2105786849
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -28,13 +28,19 @@
> [...]
>  /lib/fileset                @infinisil @hsjobeki
> +## Standard environment–related libraries
> +/lib/customisation.nix      @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/derivations.nix        @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/fetchers.nix           @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/meta.nix               @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/source-types.nix       @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/systems                @alyssais @Ericson2314 @NixOS/stdenv

Right. This is already true of `lib/systems`. I think that in a hypothetical world where `lib` was split out, these parts – like `lib/systems` – would remain in Nixpkgs and be the responsibility of the `stdenv` team, as they are much more coupled to our own infrastructure around `stdenv.mkDerivation` and so on than the “Nix standard library” feeling of much of the rest of `lib`. So I kept this consistent with the decision already made for `lib/systems`. However if they want to continue being pinged on some or all of these files I will of course modify this appropriately.

Ericson was listed before @NixOS/stdenv existed, I suppose, but I’ve removed him now.
