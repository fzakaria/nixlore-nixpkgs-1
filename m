From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Mon, 10 Feb 2025 18:57:19 +0000
Message-ID: <371032.c2648957908@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2648957908
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that pinboard-notes-backup could be fixed by doing the following:

1. Add this override to `configuration-common.nix`:

       pinboard-notes-backup = super.pinboard-notes-backup.override {
         req = self.req.override {
           http-client-tls = self.http-client-tls.override {
             tls = self.tls_1_9_0;
           };
         };
       };

2. Add this to the `extra-packages` list in `configuration-hackage2nix/main.yaml`:

       - tls < 2.0                           # 2025-02-10: needed for pinboard-notes-backup

3. Rerun `regenerate-hackage-packages.sh`.

Unfortunately, when I try to do this locally against nixpkgs commit d61f72dd7edd1b1b4c9f0b79e76ba717f3fc9d02, I get this error on step 3:

> Obtaining Hackage data …
> Generating compiler configuration …
> Running hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix …
> hackage2nix: constraint cassava ==0.5.3.2 cannot be resolved in Hackage
> This could be due the package being missing in the hackage directory
> or the file system not being case sensitive.
>
> CallStack (from HasCallStack):
>   error, called at hackage2nix/Main.hs:205:34 in main:Main
> hackage2nix: thread blocked indefinitely in an MVar operation

I don’t have the time to debug this properly to create my own PR.
