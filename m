From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Tue, 09 Jan 2024 10:30:11 +0000
Message-ID: <278907.rc1445909659@nixpkgs.nixlore.dev>
In-Reply-To: <278907.patch.1c6c527cc85d@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev> <278907.patch.1c6c527cc85d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1445909659
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redbean/package.nix b/pkgs/by-name/re/redbean/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dontUnpack = true;
> +
> +  dontBuild = true;
> +
> +  dontFixup = true; # essential, otherwise cosmopolitcan libc exec-header gets corrupted
> +
> +  installPhase = ''
> +    install -D $src $out/bin/redbean.com

Good to have:
```suggestion
    runHook preInstall
    install -D $src $out/bin/redbean.com
    runHook postInstall
```
