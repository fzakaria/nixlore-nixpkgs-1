From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Tue, 19 Mar 2024 22:27:28 +0000
Message-ID: <296832.rc1531199378@nixpkgs.nixlore.dev>
In-Reply-To: <296832.patch.de1d53c404f6@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.patch.de1d53c404f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1531199378
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gphoto2.nix b/nixos/modules/programs/gphoto2.nix
> @@ -11,12 +14,20 @@ with lib;
> [...]
> -          Whether to configure system to use gphoto2.
> -          To grant digital camera access to a user, the user must
> -          be part of the camera group:
> -          `users.users.alice.extraGroups = ["camera"];`
> +          Group created when gphoto2 is enabled.
> +
> +          To grant digital camera access to a user, the user must be part of this group:
> +          `users.users.alice.extraGroups = [options.programs.gphoto2.group.value];`.

Shouldn't this be `config.programs...` instead of `options.programs...`? (I think `options...` is only the option defaults, whereas `config...` reflects the fully merged user config.)
