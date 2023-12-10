From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.buildLua: Strip `mpv-` from `pname` when inferring `scriptName`
Date: Sun, 10 Dec 2023 02:11:20 +0000
Message-ID: <270916.rc1421671782@nixpkgs.nixlore.dev>
In-Reply-To: <270916.patch.4db7046b7f8a@nixpkgs.nixlore.dev>
References: <270916@nixpkgs.nixlore.dev> <270916.patch.4db7046b7f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270916#discussion_r1421671782
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
> @@ -21,11 +21,17 @@ lib.makeOverridable (
> [...]
>    , ... }@args:
>    let
> +    strippedName = with builtins;
> +      let groups = match "mpv[-_](.*)" pname; in
> +      if groups != null
> +      then head groups
> +      else pname
> +    ;

```suggestion
    strippedName = lib.pipe pname [
      (lib.removePrefix "mpv-")
      (lib.removePrefix "mpv_")
    ];
```
