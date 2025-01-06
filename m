From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-wallpaperengine: disable aarch64-linux build on hydra
Date: Mon, 06 Jan 2025 19:30:46 +0000
Message-ID: <367149.rc1904553530@nixpkgs.nixlore.dev>
In-Reply-To: <367149.patch.e6a0f46cbee7@nixpkgs.nixlore.dev>
References: <367149@nixpkgs.nixlore.dev> <367149.patch.e6a0f46cbee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367149#discussion_r1904553530
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
> @@ -113,7 +112,7 @@ let
>        runHook preInstall
>  
>        cp -r . $out

```suggestion
      cp --recursive --no-preserve=mode . $out
```

This should obsolete the chmod. Also, prefer long-opts in code you write once, since they are much clearer.
