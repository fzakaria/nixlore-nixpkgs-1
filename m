From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 18:06:18 +0000
Message-ID: <371906.rc1983834116@nixpkgs.nixlore.dev>
In-Reply-To: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983834116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    dontConfigure = true;
> +    dontCheckForBrokenSymlinks = true;
> +    dontInstall = false;
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    doCheck = false;
> +    outputHashAlgo = "sha256";
> +    outputHash =

```suggestion
    dontConfigure = true;
    dontCheckForBrokenSymlinks = true;
    dontFixup = true;

    outputHashMode = "recursive";
    outputHash =
```
I think we can also omit dontConfigure and dontFixup but please test those and if they don't work please provide a short log why not. Also which symlink is broken? maybe we can just rm it?
