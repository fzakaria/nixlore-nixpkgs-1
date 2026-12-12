From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Sat, 12 Dec 2026 16:14:10 +0000
Message-ID: <582738.rc4899379428@nixpkgs.nixlore.dev>
In-Reply-To: <582738.rc4733711421@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev> <582738.rc4733711421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738#discussion_r4899379428
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
> @@ -28,9 +37,46 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir -p java-src classes
> +    (cd java-src; ${jdk}/bin/jar xf ${antlrSources})
> +
> +    sed -i 's/\r$//' java-src/org/antlr/{Tool.java,tool/{CompositeGrammar,Rule}.java,grammar/v3/DefineGrammarItemsWalker.java}

done, thank you for your feedback!!!
