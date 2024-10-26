From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sat, 26 Oct 2024 19:04:00 +0000
Message-ID: <294489.rc1817907302@nixpkgs.nixlore.dev>
In-Reply-To: <294489.rc1817868285@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.rc1817868285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1817907302
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,98 @@
> [...]
> +      {
> +        assertion = cfg.domains != null || cfg.domainsFile != null;
> +        message = "Either services.duckdns.domains or services.duckdns.domainsFile has to be defined";
> +      }
> +      {
> +        assertion = !(cfg.domains != null && cfg.domainsFile != null);
> +        message = "Only one of services.duckdns.domains and services.duckdns.domainsFile can be defined";
> +      }

I think with the xor assert, the error message gets slightly confusing. I tried rewording it to `One of services.duckdns.domains and services.duckdns.domainsFile must be defined, but not both`, but I'm not happy with that either. (Think of the case when neither is set.) So I think I prefer separate assert/message. (But no strong feelings, just ignore if you want.)
