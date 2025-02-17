From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: DRYer implementation of `isInStore` in `pathWith`
Date: Mon, 17 Feb 2025 15:29:39 +0000
Message-ID: <382217.c2663446802@nixpkgs.nixlore.dev>
In-Reply-To: <382217@nixpkgs.nixlore.dev>
References: <382217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382217#issuecomment-2663446802
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing. `lib.path.hasStorePathPrefix` really wants to be passed a path, and if I'm dealing with a string, I'm not sure how to implement this without using `builtins.unsafeDiscardStringContext`:

```nix
nix-repl> /. + "${./flake.nix}"
error: a string that refers to a store path cannot be appended to a path
       at «string»:1:4:
            1| /. + "${./flake.nix}"
             |    ^
```
