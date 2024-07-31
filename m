From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Wed, 31 Jul 2024 03:43:27 +0000
Message-ID: <331085.c2259581542@nixpkgs.nixlore.dev>
In-Reply-To: <331085@nixpkgs.nixlore.dev>
References: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085#issuecomment-2259581542
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. Don't report unused argument when using together with `@args` pattern, but do report unused argument if they have a default value in this case (the default value won't take effect, as noted above)

The default value can be used.  It only has no effect if accessed though `args.`.  (weird behaviror)

```nix
nix-repl> ( { a ? 1 }@args: a) { }                                                     
1

nix-repl> ( { a ? 1 }@args: args.a) { }
error: attribute 'a' missing

       at «string»:1:19:

            1| ( { a ? 1 }@args: args.a) { }
             |                   ^

```
