From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Tue, 21 Jan 2025 11:44:41 +0000
Message-ID: <358977.rc1923573386@nixpkgs.nixlore.dev>
In-Reply-To: <358977.rc1905237378@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev> <358977.rc1905237378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#discussion_r1923573386
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -1 +1,28 @@
> [...]
> +        "unshareCgroup"
> +        "unshareUts"
> +        "unshareNet"
> +        "unsharePid"
> +        "unshareIpc"
> +        "privateTmp"
> +      ]
> +    );

Turns out this indirection is just plain unnecessary as only the `{,p}name` and `version` attrs of the `@args` pattern where used.
