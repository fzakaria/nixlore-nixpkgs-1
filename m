From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Sun, 01 Jun 2025 12:29:51 +0000
Message-ID: <376292.rc2119100182@nixpkgs.nixlore.dev>
In-Reply-To: <376292.rc1939781054@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev> <376292.rc1939781054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#discussion_r2119100182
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

I tested what I said about moving python into the `buildInputs` again and although `wike-sp` is runnable, the search provider does not seem to work from the GNOME search box. I don't think I understood the original suggestion. What we have here with the `propagatedBuildInputs` does work though so I am approving.
