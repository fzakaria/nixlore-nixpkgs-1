From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Sun, 02 Jun 2024 08:48:28 +0000
Message-ID: <305817.rc1623358934@nixpkgs.nixlore.dev>
In-Reply-To: <305817.patch.bc72d82bbdc4@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.patch.bc72d82bbdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1623358934
X-GitHub-Login: nim65s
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

`sed` should be avoided. you may use `substituteInPIace` instead
