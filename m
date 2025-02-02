From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 15:52:16 +0000
Message-ID: <376129.rc1938522383@nixpkgs.nixlore.dev>
In-Reply-To: <376129.rc1938521617@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.rc1938521617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938522383
X-GitHub-Login: bengsparks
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

Ahh yes, an override would be perfect here! I'll follow up on this, thanks for the suggestion!
