From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: add `shell` parameter
Date: Wed, 02 Jul 2025 16:20:08 +0000
Message-ID: <421834.rc2180481089@nixpkgs.nixlore.dev>
In-Reply-To: <421834.patch.b203995b2511@nixpkgs.nixlore.dev>
References: <421834@nixpkgs.nixlore.dev> <421834.patch.b203995b2511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421834#discussion_r2180481089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -315,6 +315,21 @@ rec {
>          "nounset"
>          "pipefail"
>        ],

We should probably rename bashOptions to shellOptions.

Maybe it is as easy as this?
```nix
      shellOptions ? [
        "errexit"
        "nounset"
        "pipefail"
      ],
      bashOptions ? shellOptions
```
