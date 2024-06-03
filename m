From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Mon, 03 Jun 2024 17:06:38 +0000
Message-ID: <305817.rc1624790661@nixpkgs.nixlore.dev>
In-Reply-To: <305817.patch.bc72d82bbdc4@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.patch.bc72d82bbdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1624790661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -73,42 +73,47 @@ stdenv.mkDerivation rec {
> [...]
>      chmod -R +w test-files
>      (cd test-files && ./setup.sh)
>  
>      export NEOMUTT_TEST_DIR=$(pwd)/test-files
> +
> +    # The test fails with: node_padding.c:135: Check rc == 15... failed
> +    substituteInPlace test/main.c \
> +      --replace-fail "NEOMUTT_TEST_ITEM(test_expando_node_paddingest)" ""

```suggestion
      --replace-fail "NEOMUTT_TEST_ITEM(test_expando_node_padding)" ""
```

see https://github.com/neomutt/neomutt/blob/20240425/test/main.c#L313

```
Error: no ID for constraint linkend: "mix-entry-format".
LC_ALL=C w3m -T text/html -I utf-8 -O utf-8 -dump docs/manual.html > docs/manual.txt || \
LC_ALL=C lynx -localhost -dump -nolist -nonumbers -with_backspaces \
        -display_charset=us-ascii docs/manual.html > docs/manual.txt || \
LC_ALL=C elinks -dump -no-numbering -no-references \
        docs/manual.html | sed -e 's,\\001, ,g' > docs/manual.txt
Running phase: checkPhase
substituteStream(): ERROR: pattern NEOMUTT_TEST_ITEM\(test_expando_node_paddingest\) doesn't match anything in file 'test/main.c'
/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/28li12nx981v9zx43yrwgkcm8gr768dk-neomutt-20240425.drv' failed with exit code 1;
```
