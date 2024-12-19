From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at 0.1.4
Date: Thu, 19 Dec 2024 17:50:41 +0000
Message-ID: <358856.c2555393400@nixpkgs.nixlore.dev>
In-Reply-To: <358856@nixpkgs.nixlore.dev>
References: <358856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358856#issuecomment-2555393400
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't evaluate...
```
% nix-build . -A pkgs.mautrix-slack
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'mautrix-slack-0.1.3'
         whose name attribute is located at /home/misuzu/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'mautrix-slack-0.1.3'
         at /home/misuzu/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘olm-3.2.16’ in /home/misuzu/nixpkgs/pkgs/by-name/ol/olm/package.nix:31 is marked as insecure, refusing to evaluate.
```
