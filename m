From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Fri, 21 Feb 2025 14:27:48 +0000
Message-ID: <383282.rc1965564859@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1965564859
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -258,6 +383,31 @@ in
> [...]
> +                group = mkDefault cfg.group;
> +                # if acme.root is null inherit config.security.acme Since
> +                # config.security.acme.certs.<cert>.webroot’s own default value
> +                # should take precedence set priority higher than mkOptionDefault
> +                webroot = lib.mkOverride (if hasRoot then 1000 else 2000) vhostSettings.acme.root;
> +                # Also nudge dnsProvider to null in case it is inherited
> +                dnsProvider = lib.mkOverride (if hasRoot then 1000 else 2000) null;
> +                #extraDomainNames = vhostSettings.serverAliases;

Vestigial code? Consider removing.
