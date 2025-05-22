From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rush: refactor
Date: Thu, 22 May 2025 17:06:50 +0000
Message-ID: <402045.rc2103031474@nixpkgs.nixlore.dev>
In-Reply-To: <402045.patch.52b567c09ce1@nixpkgs.nixlore.dev>
References: <402045@nixpkgs.nixlore.dev> <402045.patch.52b567c09ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402045#discussion_r2103031474
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rush.nix b/nixos/modules/programs/rush.nix
> @@ -48,62 +48,45 @@ in
> [...]
> -      default = config.security.enableWrappers;
> -      defaultText = lib.literalExpression "config.security.enableWrappers";
> -
> -      description = ''
> -        Whether to wrap the `rush` binary with a SUID-enabled wrapper.
> -        This is required if {option}`security.enableWrappers` is enabled in your configuration.
> -      '';
> -    };

When removing an option, you could add https://noogle.dev/f/lib/modules/mkRemovedOptionModule to show an error for those using it.

Also - what happens when you don't have `security.enableWrappers` enabled? Will the rush module work at all? If not, then maybe we need an assertion or warning for that case?
