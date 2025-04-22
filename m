From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: also run FFI tests
Date: Tue, 22 Apr 2025 20:04:38 +0000
Message-ID: <400669.rc2054775724@nixpkgs.nixlore.dev>
In-Reply-To: <400669.patch.a5a1cfad6d36@nixpkgs.nixlore.dev>
References: <400669@nixpkgs.nixlore.dev> <400669.patch.a5a1cfad6d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400669#discussion_r2054775724
X-GitHub-Login: NickCao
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

Try `checkFlags = [ "-C" "test/ffi" ];`
