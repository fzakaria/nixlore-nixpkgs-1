From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sat, 28 Sep 2024 21:20:00 +0000
Message-ID: <345071.rc1779759567@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779664693@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779664693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1779759567
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
> @@ -45,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>      curlWithGnuTls
>      libmms
>      glib
> +    zenity

buildInputs are where dependencies go that are used during the build and linked against at runtime.

Executables that need to exist in `$PATH` *during the build* go into `nativeBuildInputs`.

Executables that need to exist in `$PATH` at runtime need to be manually shoved into the wrappers of the executables.
