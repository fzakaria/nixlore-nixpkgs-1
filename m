From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Tue, 08 Apr 2025 13:18:08 +0000
Message-ID: <381789.rc2033176416@nixpkgs.nixlore.dev>
In-Reply-To: <381789.patch.b9ecd30d81d8@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev> <381789.patch.b9ecd30d81d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#discussion_r2033176416
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -550,6 +557,36 @@ in
>          '';
>        };
>  
> +      enableSlowDomains = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = "Whether to enable slow domains feature for rate limiting specific domains.";
> +      };

Use mkEnableOption
