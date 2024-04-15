From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `inputDerivation` should drop `outputHash` and friends
Date: Mon, 15 Apr 2024 07:34:05 +0000
Message-ID: <304209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304209
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> drv = runCommand "huh" { outputHash = "sha256-47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU="; outputHashAlgo = "sha256"; outputHashType = "flat"; } "touch $out"

nix-repl> :b drv.inputDerivation
error: fixed output derivation 'huh' is not allowed to refer to other store paths.
       You may need to use the 'unsafeDiscardReferences' derivation attribute, see the manual for more details.
```

Not really sure how to fix it without everything blowing up, so noting this for future reference.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304209
