From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Sun, 28 Apr 2024 21:50:39 +0000
Message-ID: <296832.rc1582400659@nixpkgs.nixlore.dev>
In-Reply-To: <296832.patch.de1d53c404f6@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.patch.de1d53c404f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1582400659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gphoto2.nix b/nixos/modules/programs/gphoto2.nix
> @@ -11,12 +14,20 @@ with lib;
> [...]
> -          be part of the camera group:
> -          `users.users.alice.extraGroups = ["camera"];`
> +          Group created when gphoto2 is enabled.
> +
> +          To grant digital camera access to a user, the user must be part of this group:
> +          `users.users.alice.extraGroups = [config.programs.gphoto2.group];`.
> +
> +          By default, a group named `${defaultGroup}` will be created.

```suggestion
```
the default value of the option is already documented in all docs.

Also then we can drop the let in entirely.
