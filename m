From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission_4-{qt,gtk}: fix darwin build, install darwin application bundle
Date: Sun, 31 Dec 2023 07:15:39 +0000
Message-ID: <271650.rc1438837470@nixpkgs.nixlore.dev>
In-Reply-To: <271650.rc1412905802@nixpkgs.nixlore.dev>
References: <271650@nixpkgs.nixlore.dev> <271650.rc1412905802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271650#discussion_r1438837470
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -66,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ] ++ lib.optionals stdenv.isDarwin [
>        # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
>        "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
> +      # qt translation generation segfaults
> +      "-DENABLE_NLS=OFF"

> not sure if it helps, but i noticed that the qt build doesn't pull in gettext, though when it does it seems a patch is required to utils.h so it will include libintl.h when `__APPLE__` is defined.

@emilytrau this makes sense to me, what do you think? For reference:

https://github.com/transmission/transmission/blob/a6fe2a64aa7eca089f96006cf082a12f0cde937f/libtransmission/utils.h#L34-L36
