From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Tue, 10 Feb 2026 19:48:49 +0000
Message-ID: <416165.rc2789926807@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2789926807
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,546 @@
> [...]
> +
> +  cfg = config.services.sabnzbd;
> +
> +  mandatoryGlobalSettings = {
> +    "__version__" = 19;
> +    "__encoding__" = "utf-8";
> +  };
> +  allSettings = cfg.settings // mandatoryGlobalSettings;

I think I prefer swapping the order here, so that the mandatoryGlobalSettings _can_ be overridden. Think if the package version is updated to a version not supported by the module?
