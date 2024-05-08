From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mir: Fix tests
Date: Wed, 08 May 2024 16:32:38 +0000
Message-ID: <310091.c2100965059@nixpkgs.nixlore.dev>
In-Reply-To: <310091@nixpkgs.nixlore.dev>
References: <310091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310091#issuecomment-2100965059
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MirAL & MirOil use separate versions, they're not supposed to match the main one. Unfortunately, the option to opt out of this version check seems broken. :slightly_frowning_face:

https://github.com/NixOS/nixpkgs/pull/307770, CC @nbraud 

https://github.com/NixOS/nixpkgs/blob/4f554f0ff09c4cd34ca201c759c29008d1010eac/pkgs/build-support/testers/hasPkgConfigModules/tester.nix#L58-L60

If one opts into making this a fatal mismatch with `versionCheck = true`, then `$versionCheck == 1`. Otherwise (which is the default), `$versionCheck` is empty. So this check never works correctly AFAICT, and it's always enforced.

Tested by adding
```sh
echo "versionCheck is: $versionCheck"
```
right before the if.

`versionCheck = true`: `versionCheck is: 1`
`versionCheck = false`: `versionCheck is: `
