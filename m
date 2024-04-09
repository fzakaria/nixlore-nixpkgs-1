From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 09 Apr 2024 19:20:49 +0000
Message-ID: <287236.rc1558172783@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.36c513967eed@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.36c513967eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1558172783
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -58,6 +59,14 @@ buildGoModule rec {
>      WebKit
>    ];
>  
> +  patches = [
> +    # Accept incomplete configs
> +    (fetchpatch2 {
> +      url = "https://github.com/netbirdio/netbird/pull/1586/commits/1a7e2051db312ed236e468ea0d2371bde24a393a.patch";

The patch needs a rebase:
```
error: builder for '/nix/store/ckqbdyj4r45x3fk9346q0aa8jx1ld01c-netbird-0.27.1.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/0rm9vn9vakgn2a8kza6bb6nrs7mbpx49-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/fczbw1dbsx2gh247p6h56pxdqm4gi33d-1a7e2051db312ed236e468ea0d2371bde24a393a.patch
       > patching file client/internal/config.go
       > Hunk #2 succeeded at 49 with fuzz 1 (offset 2 lines).
       > Hunk #3 succeeded at 68 (offset 3 lines).
       > Hunk #4 succeeded at 108 (offset 3 lines).
       > Hunk #5 FAILED at 165.
       > 1 out of 5 hunks FAILED -- saving rejects to file client/internal/config.go.rej
       For full logs, run 'nix log /nix/store/ckqbdyj4r45x3fk9346q0aa8jx1ld01c-netbird-0.27.1.drv'.
```
