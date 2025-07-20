From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atalkd: init
Date: Sun, 20 Jul 2025 21:19:15 +0000
Message-ID: <425554.rc2217965951@nixpkgs.nixlore.dev>
In-Reply-To: <425554.patch.75929b461294@nixpkgs.nixlore.dev>
References: <425554@nixpkgs.nixlore.dev> <425554.patch.75929b461294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425554#discussion_r2217965951
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/atalkd.nix b/nixos/modules/services/networking/atalkd.nix
> @@ -0,0 +1,89 @@
> [...]
> +      );
> +      default = { };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    system.requiredKernelConfig = [
> +      (config.lib.kernelConfig.isEnabled "APPLETALK")

Didnt know about this check, very cool!
