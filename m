From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Mon, 03 Jun 2024 18:39:23 +0000
Message-ID: <305817.rc1624893214@nixpkgs.nixlore.dev>
In-Reply-To: <305817.rc1624790661@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.rc1624790661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1624893214
X-GitHub-Login: afh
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

Seems like introduced a copy & waste error… ;) Thanks for double-checking and apologies for the turn-around…
