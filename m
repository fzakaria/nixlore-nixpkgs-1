From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Sat, 28 Oct 2023 20:26:37 +0000
Message-ID: <263744.rc1375318177@nixpkgs.nixlore.dev>
In-Reply-To: <263744.patch.fb1ccc91f74d@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.patch.fb1ccc91f74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1375318177
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -224,12 +224,23 @@ in
> [...]
> +        #
> +        # This value being lower than the current NixOS release does NOT mean your system is
> +        # out of date, out of support, or vulnerable.
> +        #
> +        # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
> +        # and migrated your data accordingly.
> +        #
> +        # For more information, see `man configuration.nix`.

I think this is good and clear. A few thoughts:
* "This option defines the first version of NixOS you have installed on this particular machine" kinda blurs the difference between the current install and previous installs of nixos on the same machine. It’s hopefully not a confusion anyone runs into, but it seems like an unneccessary confusion. Maybe "This option is neccessary to remember the version of NixOS used during initial install on this particular machine."?

* "with data not managed by NixOS configuration" this is confusing. The data is not generated from NixOS configuration, but file location, services, etc. are managed by NixOS configuration. We are looking for a beginner friendly term for "stateful data", right? How about simply "compatibility with application data (e.g. databases) that was created by older NixOS versions."

* For my personal taste, this comment is too long. I would confine more of the warnings into the option documentation. That’s exactly why the comment previously said "a) just leave this, it’s fine and b) before changing read the docs".  In the end I have no clue what works better for users. Just saying, that we maybe need a different solution before half of configuration.nix is an essay about stateVersion.^^

* Why drop the the nixos.org link? I assume for many users it is the more natural interface to read options than the man-page which is arguably only semi-made for this.

I would love to see my first two points considered somehow, the second two are nice to have.
