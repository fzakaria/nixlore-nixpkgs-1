From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Tue, 25 Mar 2025 17:14:48 +0000
Message-ID: <376292.rc2012571973@nixpkgs.nixlore.dev>
In-Reply-To: <376292.rc1939781054@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev> <376292.rc1939781054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#discussion_r2012571973
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
> @@ -61,6 +65,7 @@ python3.pkgs.buildPythonApplication rec {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>  
>      patchShebangs --update $out/share/wike/wike-sp
> +    wrapPythonProgramsIn "$out/share/wike" "$out $pythonPath"

I think this means we can move the `(python3.withPackages ...)` out of `propagatedBuildInputs` and into `buildInputs`. I've made this change and the search provider seems to be runnable.

I think this is a precautionary suggestion as propagated inputs [should be used with care](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-propagated). But correct me if I'm wrong, @SuperSandro2000 :smile:
