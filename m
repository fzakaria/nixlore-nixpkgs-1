From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Mon, 03 Jun 2024 04:58:16 +0000
Message-ID: <305817.rc1623784363@nixpkgs.nixlore.dev>
In-Reply-To: <305817.rc1623358934@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.rc1623358934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1623784363
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -73,42 +73,51 @@ stdenv.mkDerivation rec {
> [...]
> +
>      chmod -R +w test-files
>      (cd test-files && ./setup.sh)
>  
>      export NEOMUTT_TEST_DIR=$(pwd)/test-files
> +
> +    # Remove disabled tests from test runner
> +    sed -i '/(${builtins.concatStringsSep "|" finalAttrs.disabledTests})/d' test/main.c

How could multiple `--replace-*` args be constructed from `disabledTests`?

The question might make less sense for this package, as only a single test needs to be disabled, yet I'm curious about features/capabilites/uses of Nix that I may not be aware of 🙂
