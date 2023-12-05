From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Tue, 05 Dec 2023 02:02:58 +0000
Message-ID: <262133.rc1414751907@nixpkgs.nixlore.dev>
In-Reply-To: <262133.rc1414504886@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev> <262133.rc1414504886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#discussion_r1414751907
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

we can place it outside, that's no problem
