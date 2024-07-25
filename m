From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-collabora: init at 24.04.5-4
Date: Thu, 25 Jul 2024 05:42:25 +0000
Message-ID: <329525.c2249505863@nixpkgs.nixlore.dev>
In-Reply-To: <329525@nixpkgs.nixlore.dev>
References: <329525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329525#issuecomment-2249505863
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `help.nix` file is missing:

```
$ nix build --no-link -f. libreoffice-collabora.srcs.help
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/applications/office/libreoffice/default.nix:204:12:
          203|     translations = fetchurl srcsAttributes.translations;
          204|     help = fetchurl srcsAttributes.help;
             |            ^
          205|   };

       … from call site
         at lib/trivial.nix:957:7:
          956|     { # TODO: Should we add call-time "type" checking like built in?
          957|       __functor = self: f;
             |       ^
          958|       __functionArgs = args;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: path 'pkgs/applications/office/libreoffice/src-collabora/help.nix' does not exist
```
