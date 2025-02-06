From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 06 Feb 2025 15:32:17 +0000
Message-ID: <354733.rc1944938660@nixpkgs.nixlore.dev>
In-Reply-To: <354733.patch.f05513f3af28@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.patch.f05513f3af28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1944938660
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -32,6 +32,21 @@ in
> [...]
> +          Take care in using this option along with manually defining the package
> +          option above, as the two can result in conflicting sets of build dependencies.
> +          This option assumes that the package option has an overridable argument
> +          called `extraPackages`, so if you override the package option but also
> +          intend to use this option, be sure that your resulting package still honors
> +          the necessary option.
> +        '';
> +      };

I was too excited and forgot it previously -- this option changes the way we override the package, so maybe there should be a release note about it.
