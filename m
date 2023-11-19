From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 05:47:47 +0000
Message-ID: <265783.rc1398328076@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738544963@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738544963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398328076
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,304 @@
> [...]
> +            description = lib.mdDoc "The attribute that contains the users username.";
> +            default = "accountName";
> +          };
> +          emailSuffix = mkOption {
> +            type = types.str;
> +            description = lib.mdDoc "Suffix for the email, normally @example.com.";
> +            default = "@example.com";
> +          };

I suspect neither of these should have defaults at all. Perhaps this should apply to several other options as well.

The problem you're having when not setting defaults is that the option being explicitly declared forces the attributes to exist in `cfg.sync` whether the option was set or not, so `builtins.toJSON` then forces them to be evaluated.

We want to force lazy behavior and just not look at them if they're not needed, which means not putting them in the json... this is finickier than it sounds, but can be done. I attached a patch, since it's a somewhat involved change: [fix-json-laziness.patch.txt](https://github.com/NixOS/nixpkgs/files/13402477/fix-json-laziness.patch.txt)
(EDIT: Actually, on a double-check, the `options` var bound at the top in this patch is unneeded. It was left over from a previous attempt that didn't work quite right. Just leave it out.)

The patch also ensures it will eval without errors when no options under `cfg.ldap` or `cfg.sync` are set at all.
