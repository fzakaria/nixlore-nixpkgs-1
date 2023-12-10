From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.buildLua: Strip `mpv-` from `pname` when inferring `scriptName`
Date: Sun, 10 Dec 2023 02:12:26 +0000
Message-ID: <270916.rc1421671884@nixpkgs.nixlore.dev>
In-Reply-To: <270916.rc1421671782@nixpkgs.nixlore.dev>
References: <270916@nixpkgs.nixlore.dev> <270916.rc1421671782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270916#discussion_r1421671884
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

https://noogle.dev/ is great
