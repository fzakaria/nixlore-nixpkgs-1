From: "jkotran" <jkotran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph (on `staging`)
Date: Wed, 01 Jan 2025 16:21:43 +0000
Message-ID: <359723.c2567068089@nixpkgs.nixlore.dev>
In-Reply-To: <359723@nixpkgs.nixlore.dev>
References: <359723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359723#issuecomment-2567068089
X-GitHub-Login: jkotran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jkotran, I ran into this in the exact same way as you ;)
> 
> One workaround is to disable ceph. From https://github.com/jfly/snow/blob/b72ef014fede1634b5ba0da04685ff1f845e7b29/hosts/kent/printer.nix#L58:
> 
> ```nix
> pkgs.sambaFull.override {
>   # Workaround for https://github.com/NixOS/nixpkgs/issues/359723
>   enableCephFS = false;
> };
> ```

@jfly Thank you, that's a dynamite tip!
