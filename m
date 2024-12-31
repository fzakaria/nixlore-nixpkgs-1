From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Tue, 31 Dec 2024 02:07:20 +0000
Message-ID: <369540.rc1899880637@nixpkgs.nixlore.dev>
In-Reply-To: <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r1899880637
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "satdump";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "SatDump";
> +    repo = "SatDump";
> +    tag = "${finalAttrs.version}";

No need to interpolate this

`tag = finalAttrs.version;`
