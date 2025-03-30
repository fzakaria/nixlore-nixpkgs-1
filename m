From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.16.1 -> 0.17.0
Date: Sun, 30 Mar 2025 21:12:36 +0000
Message-ID: <394713.c2764748134@nixpkgs.nixlore.dev>
In-Reply-To: <394713@nixpkgs.nixlore.dev>
References: <394713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394713#issuecomment-2764748134
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it builds but I saw some test failure I guess ?
>
> ```
> termscp> Executing versionCheckPhase
> termscp> Did not find version 0.17.0 in the output of the command /nix/store/qcc9b7rz0lsvljnv3qzlp37qkbxcwa5x-termscp-0.17.0/bin/termscp --help
> termscp> Usage: termscp [<positional...>] [-b <bookmark...>] [-D] [-P <password...>] [-q] [-T <ticks>] [-v] [--wno-keyring] [<command>] [<args>]
> termscp> 
> termscp> where positional can be: 
> termscp>         - [address_a] [address_b] [local-wrkdir]
> ```
It first tries `--help` where it doesn't find the version, then `--version` where it succeeds, it's normal:
```console
termscp> Successfully managed to find version 0.17.0 in the output of the command /nix/store/qcc9b7rz0lsvljnv3qzlp37qkbxcwa5x-termscp-0.17.0/bin/termscp --version
termscp> termscp v0.17.0 (VERGEN_IDEMPOTENT_OUTPUT, VERGEN_I, 1980-01-01T00:00:00.000000000Z) - Developed by Christian Visintin <christian.visintin@veeso.dev>
termscp> Finished versionCheckPhase
```
Also it's failing for r-ryantm: https://r.ryantm.com/log/termscp/2025-03-27.log
