From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: set cflags
Date: Fri, 25 Apr 2025 19:31:42 +0000
Message-ID: <389287.rc2060784206@nixpkgs.nixlore.dev>
In-Reply-To: <389287.patch.b58ef718f995@nixpkgs.nixlore.dev>
References: <389287@nixpkgs.nixlore.dev> <389287.patch.b58ef718f995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389287#discussion_r2060784206
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
>      gawk
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-DZAPRET_GH_VER=${finalAttrs.src.tag} -DZAPRET_GH_HASH=0000000";

You can utilize the `leaveDotGit = true;` argument to `fetchFromGitHub` to set the correct commit hash. For example, adding this
```nix
    leaveDotGit = true;
    postFetch = ''
      cd "$out"
      git rev-parse --short HEAD > $out/COMMIT
      find "$out" -name .git -print0 | xargs -0 rm -rf
    '';
```
lets you then pass it via `` -DZAPRET_GH_HASH=`cat COMMIT` ``
