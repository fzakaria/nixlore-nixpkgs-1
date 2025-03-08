From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hunspell: adopt; modernize; add tests
Date: Sat, 08 Mar 2025 22:14:31 +0000
Message-ID: <319218.rc1986165463@nixpkgs.nixlore.dev>
In-Reply-To: <319218.patch.0eeed0d8edb9@nixpkgs.nixlore.dev>
References: <319218@nixpkgs.nixlore.dev> <319218.patch.0eeed0d8edb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319218#discussion_r1986165463
X-GitHub-Login: uninsane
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

i think this change is wrong. e.g. this command is buildable on master, but not on this PR branch:
```
echo ':l\n :b hunspellWithDicts [ hunspellDicts.en_US ]' | nix repl
```
