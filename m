From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Wed, 30 Apr 2025 17:43:04 +0000
Message-ID: <390952.rc2069175586@nixpkgs.nixlore.dev>
In-Reply-To: <390952.rc2061541193@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.rc2061541193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2069175586
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -228,6 +229,28 @@ let
> [...]
> +
> +          _module.freeformConfig = mkOption {
> +            # Do not show this in the documentation
> +            internal = true;
> +            visible = false;
> +            # Cant add because it has a default
> +            readOnly = true;
> +            # TODO: Implement the type

Cannot add a throw here so easily, because it breaks the documentation rendering unfortunately.
Also setting it to freeformType unconditionally breaks, because it has `default = null`. (We always require a valid type in options it seems)

So i did what @infinisil suggested now.
