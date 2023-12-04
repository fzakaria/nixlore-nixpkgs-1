From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Mon, 04 Dec 2023 21:10:57 +0000
Message-ID: <262133.rc1414504886@nixpkgs.nixlore.dev>
In-Reply-To: <262133.patch.f12eabdcbe64@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev> <262133.patch.f12eabdcbe64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#discussion_r1414504886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -1,33 +1,41 @@
> [...]
> +    # TODO: Added in 24.05, remove before 24.11
> +    assertions = [
> +      {
> +        assertion = cfg.screenrc != null -> cfg.enable;
> +        message = "`programs.screen.screenrc` has been configured, but `programs.screen.enable` is not true";
> +      }
> +    ];
> +  } // lib.mkIf cfg.enable {

There is no need to merge here
