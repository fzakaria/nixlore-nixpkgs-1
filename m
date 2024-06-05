From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 05 Jun 2024 18:14:17 +0000
Message-ID: <310088.rc1628214624@nixpkgs.nixlore.dev>
In-Reply-To: <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev> <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#discussion_r1628214624
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc.nix b/nixos/modules/virtualisation/lxc.nix
> @@ -73,5 +93,26 @@ in
> [...]
> +
> +    # `lxc-user-nic` needs suid to attach to bridge for unpriv containers.
> +    security.wrappers = lib.mkIf cfg.unpriv {
> +      lxcUserNet = {
> +        source = "${pkgs.lxc}/libexec/lxc/lxc-user-nic";
> +        setuid = true;
> +        owner = "root";
> +        group = "root";

We should protect this with a group instead of letting all users launch containers. 

- Create a group, maybe named `lxc-user`.
- Set this group to the newly created group
- Change the mode on the wrapper to ensure that world cannot execute
- Update the tests to ensure both allowed and not-allowed paths are tested.
