From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 20:09:34 +0000
Message-ID: <263188.rc1370759570@nixpkgs.nixlore.dev>
In-Reply-To: <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370759570
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,101 @@
> [...]
> +    address = mkOption {
> +      type = with types; nullOr str;
> +      default = null;
> +      description = lib.mdDoc ''
> +        The address to start the web application on.  Must be a valid IPv4 or
> +        IPv6 address.
> +      '';
> +    };

What happens if these are `null`? Do they have some kind of internal default? Maybe we should mirror the defaults externally and make them non nullable, so the user can discover the defaults in the manual more easily?
