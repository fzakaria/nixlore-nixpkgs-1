From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Fri, 15 Nov 2024 08:16:34 +0000
Message-ID: <353158.rc1843361003@nixpkgs.nixlore.dev>
In-Reply-To: <353158.rc1843293919@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev> <353158.rc1843293919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#discussion_r1843361003
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -205,7 +205,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
>          };
>          postgresql = {
>            enable = true;
> -          package = pkgs.postgresql_12;
> +          package = pkgs.postgresql_13;

> I can't currently build this test, because of some broken dependency

It built when I prepared the patches initially. Right now, we can't test it because of some other dependencies apparently, so I'll leave it that way.
cc pleroma maintainers @picnoir @kloenk @yayayayaka 

> but I wonder whether we can change this to just postgresql instead, so we don't need to bump this every year?

To me it seemed that the easiest thing I could do was to go one version forward and see if the test builds.
If so, good (the rest is IMHO a problem for the maintainer). If not, the maintainers get a CC and that's it. But yeah, I guess I'll try the default package first next time.
