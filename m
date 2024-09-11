From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tetrio-plus: split into seperate derivation
Date: Wed, 11 Sep 2024 22:32:09 +0000
Message-ID: <341251.rc1755763884@nixpkgs.nixlore.dev>
In-Reply-To: <341251.patch.d7d7797b1325@nixpkgs.nixlore.dev>
References: <341251@nixpkgs.nixlore.dev> <341251.patch.d7d7797b1325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341251#discussion_r1755763884
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
> @@ -1,29 +1,30 @@
> [...]
>    version = "0.27.2";
> +  rev = "electron-v${version}-tetrio-v${lib.versions.major tetrio-desktop.version}";
>  
>    src = fetchFromGitLab {
>      owner = "UniQMG";
>      repo = "tetrio-plus";
> -    rev = "electron-v${version}-tetrio-v${lib.versions.major tetrio-version}";
> +    rev = rev;

```suggestion
    inherit rev;
```
