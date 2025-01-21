From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: fix cross compilation
Date: Tue, 21 Jan 2025 18:58:27 +0000
Message-ID: <373662.rc1924228869@nixpkgs.nixlore.dev>
In-Reply-To: <373662.rc1922951500@nixpkgs.nixlore.dev>
References: <373662@nixpkgs.nixlore.dev> <373662.rc1922951500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373662#discussion_r1924228869
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
> @@ -100,6 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    mesonFlags = [
>      "-Ddocs=true"
> +    "--cross-file=${writeText "crossfile.conf" ''

oh, you're right. pushed a new patch: no cross-file mention anymore, just `-Dtests=...`.
