From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hunspell: adopt; modernize; add tests
Date: Sat, 15 Mar 2025 16:42:26 +0000
Message-ID: <319218.rc1997050751@nixpkgs.nixlore.dev>
In-Reply-To: <319218.rc1986165463@nixpkgs.nixlore.dev>
References: <319218@nixpkgs.nixlore.dev> <319218.rc1986165463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319218#discussion_r1997050751
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunspell/wrapper.nix b/pkgs/by-name/hu/hunspell/wrapper.nix
> @@ -0,0 +1,18 @@
> [...]
> +let
> +  searchPath = lib.makeSearchPath "share/hunspell" dicts;
> +in
> +stdenv.mkDerivation {
> +  inherit (lib.appendToName "with-dicts" hunspell) name;
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +  buildCommand = ''
> +    wrapProgram $out/bin/hunspell --prefix DICPATH : ${lib.escapeShellArg searchPath}

I also added a test for the wrapper in the main package to catch anything like this in the future
