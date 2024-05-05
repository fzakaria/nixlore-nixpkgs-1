From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Sun, 05 May 2024 10:24:50 +0000
Message-ID: <305307.rc1590272527@nixpkgs.nixlore.dev>
In-Reply-To: <305307.rc1589995318@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.rc1589995318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1590272527
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,179 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.nginx != { } -> cfg.domain != null;
> +        message = "A domain is required to setup nginx.";

As we have `virtualHosts.${cfg.domain}` in our case it is required to set the `domain` option
