From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.48.0 -> 0.51.0
Date: Mon, 29 Jan 2024 09:54:46 +0000
Message-ID: <279591.rc1469340731@nixpkgs.nixlore.dev>
In-Reply-To: <279591.patch.a44fef7dee72@nixpkgs.nixlore.dev>
References: <279591@nixpkgs.nixlore.dev> <279591.patch.a44fef7dee72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279591#discussion_r1469340731
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
> @@ -47,9 +47,7 @@ rebar3Relx {
>    # tests seem to be a bit flaky on darwin, skip them for now
>    doCheck = !stdenv.isDarwin;
>    installPhase = ''
> -    mkdir -p $out/bin
> -    cp _build/default/bin/erlang_ls $out/bin/
> -    cp _build/dap/bin/els_dap $out/bin/
> +    make PREFIX=$out install

Looks like this can be replaced by `installFlags = [ "PREFIX=$(out)" ];`?
