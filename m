From: "Petemir" <Petemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-sync-server: unit failed to start while creating SYNC_BASE
Date: Wed, 30 Apr 2025 13:43:59 +0000
Message-ID: <402771.c2842039997@nixpkgs.nixlore.dev>
In-Reply-To: <402771@nixpkgs.nixlore.dev>
References: <402771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402771#issuecomment-2842039997
X-GitHub-Login: Petemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. afaik, this is expected to fail.

OK, I had no idea about any potential restrictions in this module; usually, I am able to set custom paths in other modules without issues. I saw no comments about that in [NixOS options search](https://search.nixos.org/options?channel=24.11&show=services.anki-sync-server.baseDirectory&from=0&size=50&sort=relevance&type=packages&query=anki-sync), although next to the module's source I did find a [markdown file](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/misc/anki-sync-server.md) that provides the default baseDirectory (funnily enough, it suggests "/home/anki/data" as an alternative, but I do wonder if it would actually work)

>  2. did you make any other changes to your config? trying your provided configuration yields a different error in my test environment (as expected)

I can think of two:
* When I first saw the error it actually pointed to e.g. `/home/user/data/anki`, so I created that directory, and after running it again I had a similar error (always an OS error regarding to creating or access permissions), but this time pointing to e.g. `/home/user/data/anki/username`.
* I did not include the `users` array on my configuration. Therefore, a revised version could be:

```
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    pkgs.anki-sync-server
  ];

  services.anki-sync-server = {
    enable = true;
 
    baseDirectory = "~/data/anki";

    users = [
      {
        username = "anki_username";
        password = "random_string";
      }
    ];
  };
}
```
