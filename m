From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Sun, 02 Jun 2024 21:48:13 +0000
Message-ID: <305817.rc1623658158@nixpkgs.nixlore.dev>
In-Reply-To: <305817.rc1623358934@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.rc1623358934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1623658158
X-GitHub-Login: SuperSandro2000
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

> What are the reasons that `sed` should be avoided? If I'm not mistaken it is part of `stdenv`…

It doesn't log none matches.

> What I dislike about this approach is that it calls substituteInPlace for every disabled test 🙁 Is there a more nixpkgsy or elegant way?

You can call it with multiple --replace-* args
