From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2-bin: 1.7.5919 -> 2.1.17, derivation improvements
Date: Sat, 20 Jul 2024 11:20:45 +0000
Message-ID: <328620.c2241093762@nixpkgs.nixlore.dev>
In-Reply-To: <328620@nixpkgs.nixlore.dev>
References: <328620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328620#issuecomment-2241093762
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh sure! `pcsx2-bin` is a darwin-only derivation for now, whilst `pcsx2` is linux-only.

The update scripts - regardless of being executed on my local device, or via the update bot @r-ryantm - fail because we import `pcsx2` as a requirement to build `pcsx2-bin` (because we need the `meta` attributes from it).
So we import a linux-only derivation whilst being on a darwin builder.

Error can be seen here: https://r.ryantm.com/log/pcsx2-bin/2024-07-13.log

```
     error: Package âpcsx2-2.0.2â in /var/cache/nixpkgs-update/worker/worktree/pcsx2-bin/pkgs/by-name/pc/pcsx2-bin/package.nix:37 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           {
             cpu = {
               bits = 64;
               family = "x86";
             };
             kernel = {
               families = {
                 darwin = {
                   _type = "exec-format";
                   name = "darwin";
                 };
               };
             };
           }
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```

To avoid this, I chose to isolate `pcsx2-bin` from `pcsx2`.
