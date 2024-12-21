From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supergee: init at 0-unstable-2023-11-21
Date: Sat, 21 Dec 2024 19:55:31 +0000
Message-ID: <367050.rc1894679552@nixpkgs.nixlore.dev>
In-Reply-To: <367050.patch.a8fe4730e372@nixpkgs.nixlore.dev>
References: <367050@nixpkgs.nixlore.dev> <367050.patch.a8fe4730e372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367050#discussion_r1894679552
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supergee/package.nix b/pkgs/by-name/su/supergee/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace BeetService.vala \
> +      --replace-fail '"beet"' '"${lib.getExe beets}"'
> +  '';
> +
> +  preConfigure = ''
> +    runHook preBuild

this runHook should only be used in buildPhase
