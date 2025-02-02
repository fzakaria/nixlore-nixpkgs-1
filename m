From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 15:47:48 +0000
Message-ID: <376129.rc1938521617@nixpkgs.nixlore.dev>
In-Reply-To: <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938521617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  # The torcheval 0.0.6 lib depends on a torchtnt>=0.0.5, however the available versions
> +  # of torchtnt on nixpkgs (0.4.2 at the time of writing) are not compatible due to missing methods.
> +  #
> +  # To remedy this, the torchtnt-nightly commit on Github that was published on the same day as
> +  # the torcheval 0.0.6 lib is used in lieu of a properly packaged torchtnt lib,
> +  # as it is doubtful that this particular release of torchtnt is useful outside of this package.
> +  torchtnt = callPackage ./torchtnt-nightly.nix { };

We should work with overrides if possible or add a second version. Private libraries like this are not that great
