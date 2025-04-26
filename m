From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Sat, 26 Apr 2025 18:43:46 +0000
Message-ID: <390952.rc2061541193@nixpkgs.nixlore.dev>
In-Reply-To: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2061541193
X-GitHub-Login: roberth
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

If we can't use a type properly here because of implementation reasons (see `apply`, which is a workaround), we might put a `throw "Type for _module.freeformConfig not implemented. The option value is currently hardcoded."` placeholder here, ideally with a little bit more explanation.
