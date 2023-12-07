From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap: init at unstable-2023-12-06
Date: Thu, 07 Dec 2023 12:19:24 +0000
Message-ID: <272596.c1845243728@nixpkgs.nixlore.dev>
In-Reply-To: <272596@nixpkgs.nixlore.dev>
References: <272596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272596#issuecomment-1845243728
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having the yarn fetcher depend on `src` makes it [IFD](https://nixos.org/manual/nix/unstable/language/import-from-derivation), which is not enabled on hydra for performance reasons.
```
$ nix-instantiate -A home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap --option allow-import-from-derivation false
error:
       … while evaluating the 'name' attribute of a derivation

         at «none»:0: (source not available)

       … while evaluating a branch condition

         at /home/hexa/git/nixos/master/lib/strings.nix:1173:3:

         1172|   # First detect the common case of already valid strings, to speed those up
         1173|   if stringLength string <= 207 && okRegex string != null
             |   ^
         1174|   then unsafeDiscardStringContext string

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot build '/nix/store/p1d8z3rsp3mmywlrlddm0lsdq64xnrsv-source.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
