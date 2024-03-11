From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.references: use `runNixOSTest` instead of `nixosTest`
Date: Mon, 11 Mar 2024 09:43:05 +0000
Message-ID: <292759.rc1519416530@nixpkgs.nixlore.dev>
In-Reply-To: <292759.patch.abf7172bfafd@nixpkgs.nixlore.dev>
References: <292759@nixpkgs.nixlore.dev> <292759.patch.abf7172bfafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292759#discussion_r1519416530
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/references/default.nix b/pkgs/build-support/trivial-builders/test/references/default.nix
> @@ -89,36 +90,41 @@ let
>        mainProgram = "references-test";
>      };
>    });
> +
> +  getSelf = lib.getAttrFromPath selfAttrPath;

Not super happy about this. Could we do `config.node.pkgs.callPackage ./. {}` instead? See next comment.
