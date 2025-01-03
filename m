From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 03 Jan 2025 04:34:37 +0000
Message-ID: <365218.rc1901459510@nixpkgs.nixlore.dev>
In-Reply-To: <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1901459510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,309 @@
> [...]
> +      recommendedTlsSettings = true;
> +      recommendedZstdSettings = true;
> +      recommendedOptimisation = true;
> +
> +      appendHttpConfig = ''
> +        limit_req_zone $binary_remote_addr zone=requestLimit:10m rate=5r/s;
> +        limit_req_status 429;
> +        limit_req zone=requestLimit burst=20 nodelay;

In my experience limit_req is extremely hard to be configured generally and we should omit it.
