From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.buildLua: Strip `mpv-` from `pname` when inferring `scriptName`
Date: Tue, 12 Dec 2023 00:02:04 +0000
Message-ID: <270916.rc1423253048@nixpkgs.nixlore.dev>
In-Reply-To: <270916.rc1421671782@nixpkgs.nixlore.dev>
References: <270916@nixpkgs.nixlore.dev> <270916.rc1421671782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270916#discussion_r1423253048
X-GitHub-Login: nicoonoclaste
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

Those aren't equivalent though: the chained calls to `removePrefix` would turn `mpv_mpv-foo` into `foo`.
(And yes, noogle is great <3)
