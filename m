From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Mar 2025 19:08:40 +0000
Message-ID: <374647.rc1999449249@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1999070121@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1999070121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1999449249
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/server.nix b/nixos/modules/services/networking/firezone/server.nix
> @@ -0,0 +1,1210 @@
> [...]
> +        {option}`services.firezone.server.settings`. Refer to the settings
> +        option for more information regarding the actual variables and how
> +        filtering rules are applied for each component.
> +      '';
> +      type = types.submodule {
> +        freeformType = types.attrsOf types.path;
> +        options = {
> +          RELEASE_COOKIE = mkOption {

The variables in here will be directly read by firezone, but firezone expects them to contain the value, not a file. But since there are so many variables that a user may want/need to pass as a secret, I opted for a `settingsSecret` as a pendant to `settings`, which just reads the content from a file and sets the variable.. I find this better than giving the user a `environmentFile` option, since its allows us to document the variables which are being set and we can use `LoadCredential` in the background. So basically "RFC42 style secret settings", hope that makes sense
