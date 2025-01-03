From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 03 Jan 2025 17:05:40 +0000
Message-ID: <365218.rc1901988495@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1901459510@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1901459510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1901988495
X-GitHub-Login: thohlt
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

Yes, that is correct, I removed it. I will be using PostgREST custom validation (https://docs.postgrest.org/en/v12/references/auth.html#custom-validation) to make this easier and more fine-grained.
