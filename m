From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: add `package` option
Date: Tue, 07 May 2024 04:34:05 +0000
Message-ID: <309534.rc1591799085@nixpkgs.nixlore.dev>
In-Reply-To: <309534.rc1590896825@nixpkgs.nixlore.dev>
References: <309534@nixpkgs.nixlore.dev> <309534.rc1590896825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309534#discussion_r1591799085
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
> @@ -10,6 +10,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>          coreutils
>          procps # kill collides with coreutils' to test https://github.com/NixOS/nixpkgs/issues/56432
>        ];
> +      # TODO: remove if/when #267880 is merged and this is a default
> +      services.logrotate.enable = false;

> This is a bit out of scope of this PR don't you think?

definitely. i just couldn't run this test otherwise due to the issues mentioned there and thought it may be nice to add for others

> Maybe it deserve its own commit.

would that be acceptable in this PR as well or should i make a second? i'll split it for now in any case
