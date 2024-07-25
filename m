From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.*: disable strictDeps
Date: Thu, 25 Jul 2024 05:30:10 +0000
Message-ID: <329822.c2249494436@nixpkgs.nixlore.dev>
In-Reply-To: <329822@nixpkgs.nixlore.dev>
References: <329822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329822#issuecomment-2249494436
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, i hacked one kde package to get access to `mkKdeDerivation` with cmake overriden. there is probably a better way to do it but looped over all attribs with cmake in nativeBuildInputs and strictDeps set and then just tried to build with the fixed cmake.
eg:
```
    if [[ ${attr} == kdePackages.* ]]; then
        # hack for kdePackages becase mkKdeDerivation is not an accessible
        # attribute and provides cmake added a passthru for access.
        cmd=(nix-build --no-out-link -E "with import ./.{}; ${attr}.override { mkKdeDerivation = kdePackages.yakuake.passthru.dev.override { cmake = cmake2;}; }")
        # nix-build -E 'with import ./.{}; kdePackages.kdebugsettings.overrideAttrs { strictDeps = false; }'
    else
        cmd=(nix-build --no-out-link -E "with import ./. {}; ${attr}.override { cmake = cmake2; }")
    fi
```
