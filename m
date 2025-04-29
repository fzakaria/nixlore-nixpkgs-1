From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokieli: 0-unstable-2024-12-12 -> 0-unstable-2025-04-28
Date: Tue, 29 Apr 2025 09:25:56 +0000
Message-ID: <402757.c2838078698@nixpkgs.nixlore.dev>
In-Reply-To: <402757@nixpkgs.nixlore.dev>
References: <402757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402757#issuecomment-2838078698
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, [--chrdir](https://github.com/NixOS/nixpkgs/blob/5a14f65ad41c13206937adcc22efd06f9cbfef5f/pkgs/by-name/do/dokieli/package.nix#L58) doesn't work anymore, apparently:
> 
> ```
> $ ./result/bin/dokieli --help
> ./result/bin/dokieli: line 14: cd: /nix/store/6g7dakc2c42pwswd635sy1ca7sp1caz6-dokieli-0-unstable-2025-04-28/deps/dokieli: No such file or directory
> ```

I think it's because the postFix changes dir to a non existent one? the install phase copies things to $out so I've changed the post fix to that.

```
 $ ./result/bin/dokieli --help

  serve - Static file serving and directory listing

  USAGE

    $ serve --help
    $ serve --version
    $ serve folder_name
    $ serve [-l listen_uri [-l ...]] [directory]
...
```
