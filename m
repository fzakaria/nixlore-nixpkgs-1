From: "cch000" <cch000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraStructuredConfig seems to be ignored when using linuxManualConfig
Date: Fri, 26 Apr 2024 17:10:15 +0000
Message-ID: <307014.c2079773188@nixpkgs.nixlore.dev>
In-Reply-To: <307014@nixpkgs.nixlore.dev>
References: <307014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307014#issuecomment-2079773188
X-GitHub-Login: cch000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporal workaround:
```nix
configfile =
      builtins.toPath
      (builtins.toFile "config" (
        lib.strings.concatLines [
          (builtins.readFile ./config)
          "CONFIG_MZEN3=y"
        ]
      ));
```
