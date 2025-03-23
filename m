From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadered: unbreak
Date: Sun, 23 Mar 2025 02:38:54 +0000
Message-ID: <388448.rc2008995649@nixpkgs.nixlore.dev>
In-Reply-To: <388448.patch.e0b77214333e@nixpkgs.nixlore.dev>
References: <388448@nixpkgs.nixlore.dev> <388448.patch.e0b77214333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388448#discussion_r2008995649
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadered/package.nix b/pkgs/by-name/sh/shadered/package.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./install_path_fix.patch
> +    ./0001-treewide-add-missing-includes.patch

```suggestion
    (fetchpatch2 {
      url = "https://github.com/dfranx/SHADERed/commit/f9c44368e0fb6f5b6823e1347fcc1a1b680e00aa.patch?full_index=1";
      name = "missing-includes.patch";
      hash = "sha256-2SBU5AV3Gcm21jdHJLhgnHrLJfJ3KwF3Dsu/Zivhc3s=";
    })
```
This patch is already in PRs upstream and it's not specific to nixpkgs so maybe it's better to just pull it instead of including in tree
