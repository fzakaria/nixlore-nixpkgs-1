From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpb: init at 1.11.1
Date: Mon, 11 Nov 2024 14:10:57 +0000
Message-ID: <354821.rc1836731002@nixpkgs.nixlore.dev>
In-Reply-To: <354821.patch.fcb0131cc86c@nixpkgs.nixlore.dev>
References: <354821@nixpkgs.nixlore.dev> <354821.patch.fcb0131cc86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354821#discussion_r1836731002
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpb/package.nix b/pkgs/by-name/mp/mpb/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  configureFlags = [
> +    "--with-libctl=no"
> +    "--enable-shared"
> +    "--enable-maintainer-mode"
> +    "--disable-dependency-tracking"
> +  ];

And add here 
```suggestion
  ++ lib.optional (! stdenv.hostPlatform.isStatic) "--enable-shared";
```
with a conditional
