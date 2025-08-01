From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 01 Aug 2025 12:18:25 +0000
Message-ID: <416148.rc2247836707@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2247836707
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,530 @@
> [...]
> +      base_domain = cfg.baseDomain;
> +      prefer_wildcard_cert = false;
> +    };
> +    server = {
> +      external_port = 3000;
> +      internal_port = 3001;
> +      next_port = 3002;
> +      internal_hostname = "localhost";

Could you add a comment explaining what `internal_hostname` does and why we shouldn't change it from `localhost` and why the upstream default *isn't* `localhost`? It's already been accidentally removed in one refactor, and it seems like such a weird quirk that it deserves some developer documentation.
