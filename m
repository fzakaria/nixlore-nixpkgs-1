From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Thu, 14 May 2026 09:16:54 +0000
Message-ID: <409878.rc3240338962@nixpkgs.nixlore.dev>
In-Reply-To: <409878.rc3237407667@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.rc3237407667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3240338962
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-drive.nix b/nixos/modules/services/web-apps/lasuite-drive.nix
> @@ -0,0 +1,523 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    warnings = mkIf (cfg.enableNginx && !(hasSuffix "/" cfg.s3Url)) [
> +      ''
> +        services.lasuite-drive.s3Url does not finish with a trailing /.
> +              This will potentially lead nginx to do bad requests.''

I do not have a reference but with my testings, I found out that the request to the the `media/item/<id>/<file>` endpoint return a 403 if the `s3Url` does not end with a trailing slash.
