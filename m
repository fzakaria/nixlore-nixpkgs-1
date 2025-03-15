From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anakron: init at 0.3.1
Date: Sat, 15 Mar 2025 19:50:05 +0000
Message-ID: <389852.rc1997267548@nixpkgs.nixlore.dev>
In-Reply-To: <389852.rc1997240732@nixpkgs.nixlore.dev>
References: <389852@nixpkgs.nixlore.dev> <389852.rc1997240732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389852#discussion_r1997267548
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "anakron";
> +  version = "0.3.1";
> +
> +  src = fetchzip {
> +    url = "https://github.com/molarmanful/ANAKRON/releases/download/v${version}/ANAKRON-release_v${version}.zip";

I've looked into this a little bit more. There is a reason!

With `fetchzip` I'm downloading an artifact that is built by a CI system, not the zip archive of the source code.

`fetchFromGitHub` is limited to downloading the source code.
