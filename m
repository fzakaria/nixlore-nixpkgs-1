From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: also run FFI tests
Date: Sun, 01 Jun 2025 17:20:01 +0000
Message-ID: <400669.rc2119357734@nixpkgs.nixlore.dev>
In-Reply-To: <400669.rc2054775724@nixpkgs.nixlore.dev>
References: <400669@nixpkgs.nixlore.dev> <400669.rc2054775724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400669#discussion_r2119357734
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -132,6 +133,13 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
> +  # Only uses in tree BQN executable, so doesn't make sense in installCheckPhase
> +  checkPhase = ''
> +    runHook preCheck
> +    make -C test/ffi
> +    runHook postCheck
> +  '';

Yes, that seems to work. I pushed it.
