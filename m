From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Fri, 24 Jan 2025 16:01:06 +0000
Message-ID: <376292.rc1928911454@nixpkgs.nixlore.dev>
In-Reply-To: <376292.patch.e77816dadf15@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev> <376292.patch.e77816dadf15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#discussion_r1928911454
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
> @@ -41,26 +25,18 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
>    # prevent double wrapping
>    dontWrapGApps = true;
>    preFixup = ''
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>  
>      patchShebangs --update $out/share/wike/wike-sp
> +    wrapGApp $out/share/wike/wike-sp

Maybe try this?

```suggestion
    wrapPythonProgramsIn "$out/share/wike" "$out $pythonPath"
```
