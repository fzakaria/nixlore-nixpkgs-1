From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 14 Nov 2023 22:08:29 +0000
Message-ID: <266880.rc1393365671@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1393365671
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/docuseal.nix b/nixos/modules/services/web-apps/docuseal.nix
> @@ -0,0 +1,174 @@
> [...]
> +      description = lib.mdDoc ''
> +        User under which docuseal runs. If it is set to "docuseal",
> +        that user will be created, otherwise it should be set to the
> +        name of a user created elsewhere.
> +      '';
> +      type = lib.types.str;
> +      default = "docuseal";
> +    };

I see that you use `DynamicUser`.

First off, I _think_ the documentation is wrong -- systemd will just create a dynamic user/group of the given name if necessary. No need to explicitly create it before running the service. (At least that's the way I've experienced it, but please correct me if somebody knows better).

Secondly, what's the point of being able to specify the `user`/`group`? Does the service need to read files from outside of its state directory?
