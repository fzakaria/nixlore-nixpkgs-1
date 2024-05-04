From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Sat, 04 May 2024 14:21:39 +0000
Message-ID: <305307.rc1589995318@nixpkgs.nixlore.dev>
In-Reply-To: <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1589995318
X-GitHub-Login: stuebinm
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

the message here isn't technically correct, since a virtualhost's name may also be set inside its config via [services.nginx.virtualHosts.<name>.serverName](https://search.nixos.org/options?channel=23.11&show=services.nginx.virtualHosts.%3Cname%3E.serverName&from=0&size=50&sort=relevance&type=packages&query=services.nginx.virtualHosts.%3Cname%3E.serverName), it just defaults to the block's attribute name (but i'm not sure if it's a big deal here).
