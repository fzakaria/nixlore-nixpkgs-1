From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ezstream: 0.6.0 -> 1.0.2
Date: Fri, 09 May 2025 16:32:10 +0000
Message-ID: <400675.rc2082038962@nixpkgs.nixlore.dev>
In-Reply-To: <400675@nixpkgs.nixlore.dev>
References: <400675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400675#discussion_r2082038962
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/ezstream/package.nix b/pkgs/by-name/ez/ezstream/package.nix
> @@ -7,28 +7,37 @@
> [...]
> -    url = "https://ftp.osuosl.org/pub/xiph/releases/ezstream/${pname}-${version}.tar.gz";
> -    sha256 = "f86eb8163b470c3acbc182b42406f08313f85187bd9017afb8b79b02f03635c9";
> +    url = "https://ftp.osuosl.org/pub/xiph/releases/ezstream/ezstream-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-Ed6Jf0ValbpYVGvc1AqV072mmGbsX3h5qDsCQSbFTCo=";
>    };
> 
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    sed -i 's/#include <sys\/stat.h>/#include <stddef.h>\n&/' src/playlist.c

Why not `substituteInPlace` here too ?

I thought there was an issue on darwin with `sed -i`, and had to use eg. `sed -i.bak`, but maybe this is not a problem with nix.
