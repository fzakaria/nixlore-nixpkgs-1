From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-mdb: init at 1.0.0
Date: Fri, 16 May 2025 07:40:43 +0000
Message-ID: <403322.rc2092512231@nixpkgs.nixlore.dev>
In-Reply-To: <403322.patch.30eebcb427ed@nixpkgs.nixlore.dev>
References: <403322@nixpkgs.nixlore.dev> <403322.patch.30eebcb427ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403322#discussion_r2092512231
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-mdb/package.nix b/pkgs/by-name/ta/taler-mdb/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    libnfc
> +    libsodium
> +    qrencode
> +    taler-exchange
> +    taler-merchant
> +  ];
> +
> +  doInstallCheck = true;

Do you mean

```suggestion
  doCheck = true;
```

I don't see any installCheck runs in ofborg log

```
Running phase: installCheckPhase
installcheck flags: SHELL=/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash installcheck
Making installcheck in contrib
make[1]: Entering directory '/build/taler-mdb/contrib'
Making installcheck in .
make[2]: Entering directory '/build/taler-mdb/contrib'
make[2]: Nothing to be done for 'installcheck-am'.
make[2]: Leaving directory '/build/taler-mdb/contrib'
make[1]: Leaving directory '/build/taler-mdb/contrib'
Making installcheck in src
make[1]: Entering directory '/build/taler-mdb/src'
make[1]: Nothing to be done for 'installcheck'.
make[1]: Leaving directory '/build/taler-mdb/src'
Making installcheck in doc
make[1]: Entering directory '/build/taler-mdb/doc'
Making installcheck in .
make[2]: Entering directory '/build/taler-mdb/doc'
make[2]: Nothing to be done for 'installcheck-am'.
make[2]: Leaving directory '/build/taler-mdb/doc'
make[1]: Leaving directory '/build/taler-mdb/doc'
Making installcheck in .
make[1]: Entering directory '/build/taler-mdb'
make[1]: Nothing to be done for 'installcheck-am'.
make[1]: Leaving directory '/build/taler-mdb'
```
