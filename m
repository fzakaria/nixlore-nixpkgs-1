From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 18 Dec 2024 11:52:36 +0000
Message-ID: <321026.c2551126228@nixpkgs.nixlore.dev>
In-Reply-To: <321026@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#issuecomment-2551126228
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada 

So babashka fails on this test: https://github.com/NixOS/nixpkgs/blob/394571358ce82dff7411395829aa6a3aad45b907/pkgs/development/interpreters/babashka/default.nix#L38C1-L39C1

```$out/bin/bb '(prn "bépo àê")' | fgrep 'bépo àê'```

It outputs `"b?po ??"` on my end, is my system's locale/encoding leaking somewhere? 

I tried it on my other NixOS machine and it works:

```
~$ nix build "github:farnoy/nixpkgs?branch=oracle-graalvm#babashka"
~ 35s $ nix eval "github:farnoy/nixpkgs?branch=oracle-graalvm#babashka"
«derivation /nix/store/18ikvgm7qy41vkwhjyc8zmvyhic2i28a-babashka-1.12.194.drv»
~$ nix log /nix/store/18ikvgm7qy41vkwhjyc8zmvyhic2i28a-babashka-1.12.194.drv | grep '"b'
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/18ikvgm7qy41vkwhjyc8zmvyhic2i28a-babashka-1.12.194.drv^*'
"bépo àê"
```

I don't know how to debug this deeper than this, but I think something from the environment is leaking
