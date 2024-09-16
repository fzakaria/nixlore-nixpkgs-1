From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra: fix cqlsh not working
Date: Mon, 16 Sep 2024 08:57:02 +0000
Message-ID: <335084.rc1760771577@nixpkgs.nixlore.dev>
In-Reply-To: <335084.patch.ed4a1c2451de@nixpkgs.nixlore.dev>
References: <335084@nixpkgs.nixlore.dev> <335084.patch.ed4a1c2451de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335084#discussion_r1760771577
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
> @@ -98,11 +102,18 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  postFixup = ''
> +    # Remove cassandra bash script wrapper.
> +    # The wrapper searches for a suitable python version and is not necessary with Nix.
> +    rm $out/bin/cqlsh
> +    # Make "cqlsh.py" accessible by invoking "cqlsh"
> +    ln -s $out/bin/cqlsh.py $out/bin/cqlsh
> +    wrapPythonPrograms

Could you show me (`cat`) `$out/bin/cqlsh` and `$out/bin/.cqlsh_wrapped` (just `import` part)?
