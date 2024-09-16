From: "zilti" <zilti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken egg updates
Date: Mon, 16 Sep 2024 21:34:00 +0000
Message-ID: <342360.c2354068026@nixpkgs.nixlore.dev>
In-Reply-To: <342360@nixpkgs.nixlore.dev>
References: <342360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342360#issuecomment-2354068026
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good, but the commit summaries should be prefixed with a package name. Previous update commits used chickenPackages.chickenEggs.

Okay. I renamed the last commit now; I am not sure how to rename earlier ones.

> How do you repro this?

I basically created an .envrc with the packages chicken and chickenPackages_5.chickenEggs.coops-utils, and enabled installation of "broken" packages. This is the output:

```
error: builder for '/nix/store/4af2l77r5rzlkzbbkb6l92ja9jr9mwsa-chicken-coops-utils-2.2.3.drv' failed with exit code 70;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1679607780 of file coops-utils-2.2.3/tests/run.scm
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > The following installed extensions are outdated, because `coops-utils' requires later versions:
       >
       >   coops (0.0.0 -> 1.3)
       >
       > Do you want to replace the existing extensions? (yes/no/abort)
       > Error: (string->list) bad argument type - not a string: #!eof
       For full logs, run 'nix log /nix/store/4af2l77r5rzlkzbbkb6l92ja9jr9mwsa-chicken-coops-utils-2.2.3.drv'.
error: 1 dependencies of derivation '/nix/store/3dnc30cd6058j11hrw54ph06gl7s8b9g-nix-shell-env.drv' failed to build
```
