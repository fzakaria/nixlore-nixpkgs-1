From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud31: init at 31.0.0
Date: Mon, 03 Mar 2025 22:57:01 +0000
Message-ID: <385060.c2695755510@nixpkgs.nixlore.dev>
In-Reply-To: <385060@nixpkgs.nixlore.dev>
References: <385060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385060#issuecomment-2695755510
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it also need an entry in `pkgs/servers/nextcloud/packages/apps/recognize.nix`? Otherwise the eval fails as:
```
$ nix build --no-link -f. nextcloud31Packages.apps
  error:
       … while evaluating the attribute 'recognize'
         at pkgs/servers/nextcloud/packages/thirdparty.nix:10:7:
            9|       hmr_enabler = callPackage ./apps/hmr_enabler.nix { };
           10|       recognize = callPackage ./apps/recognize.nix { inherit ncVersion; };
             |       ^
           11|

       … while evaluating the 'name' attribute of a derivation

       … while evaluating a branch condition
         at lib/strings.nix:2700:3:
         2699|   # First detect the common case of already valid strings, to speed those up
         2700|   if stringLength string <= 207 && okRegex string != null
             |   ^
         2701|   then unsafeDiscardStringContext string

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute '"31"' missing
       at pkgs/servers/nextcloud/packages/apps/recognize.nix:37:24:
           36|   };
           37|   currentVersionInfo = latestVersionForNc.${ncVersion};
             |                        ^
           38| in
       Did you mean one of 30, 28 or 29?
```
