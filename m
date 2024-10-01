From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tetrio-plus: split into seperate derivation
Date: Tue, 01 Oct 2024 17:15:55 +0000
Message-ID: <341251.rc1783223264@nixpkgs.nixlore.dev>
In-Reply-To: <341251.rc1783025579@nixpkgs.nixlore.dev>
References: <341251@nixpkgs.nixlore.dev> <341251.rc1783025579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341251#discussion_r1783223264
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
> @@ -14,17 +14,17 @@
> [...]
>    version = "0.27.2";
> +  rev = "electron-v${version}-tetrio-v${lib.versions.major tetrio-desktop.version}";
>  
>    src = fetchFromGitLab {
>      owner = "UniQMG";
>      repo = "tetrio-plus";
> -    rev = "electron-v${version}-tetrio-v${lib.versions.major tetrio-version}";
> +    inherit rev;

Used in changelog, wanted to reduce duplication, can revert.
