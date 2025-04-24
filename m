From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunspell: refactor, to by-name and add withDicts helper
Date: Thu, 24 Apr 2025 16:07:06 +0000
Message-ID: <397817.rc2058795292@nixpkgs.nixlore.dev>
In-Reply-To: <397817.patch.d8220bdba88e@nixpkgs.nixlore.dev>
References: <397817@nixpkgs.nixlore.dev> <397817.patch.d8220bdba88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397817#discussion_r2058795292
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunspell/wrapper.nix b/pkgs/by-name/hu/hunspell/wrapper.nix
> @@ -1,33 +1,39 @@
> [...]
> +  buildEnv {
> +    inherit (lib.appendToName "with-dicts" hunspell) name;
>  
> -  buildCommand = ''
> -    makeWrapper ${lib.getExe hunspell} $out/bin/hunspell \
> -      --prefix DICPATH : ${lib.escapeShellArg searchPath}
> -  '';
> +    paths = f hunspellDicts;

```suggestion
    paths = f dicts;
```
