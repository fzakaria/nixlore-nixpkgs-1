From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: add installWrapper option
Date: Fri, 27 Dec 2024 13:52:41 +0000
Message-ID: <368539.rc1898524143@nixpkgs.nixlore.dev>
In-Reply-To: <368539.rc1898520600@nixpkgs.nixlore.dev>
References: <368539@nixpkgs.nixlore.dev> <368539.rc1898520600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368539#discussion_r1898524143
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -9,11 +9,27 @@ let
> [...]
> +    runCommand "swapspace"
> +      {
> +        buildInputs = [ makeWrapper ];
> +      }
> +      ''
> +        mkdir -p $out/bin
> +        makeWrapper ${lib.getExe cfg.package} $out/bin/swapspace \
> +          --add-flags "-c ${configFile}"

```console
$ nom-build -A nixosTests.swapspace
Finished at 19:22:23 after 9s
/nix/store/3vzc83dqzwqkh0gilq1aszsgx8c415cq-vm-test-run-swapspace
```
