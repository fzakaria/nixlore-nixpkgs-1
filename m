From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add CAP_NET_BIND_SERVICE when lighthouse node serves DNS
Date: Mon, 13 Jan 2025 08:13:59 +0000
Message-ID: <353665.rc1912805429@nixpkgs.nixlore.dev>
In-Reply-To: <353665.rc1845309329@nixpkgs.nixlore.dev>
References: <353665@nixpkgs.nixlore.dev> <353665.rc1845309329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353665#discussion_r1912805429
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -210,6 +210,11 @@ in
>              ''
>              settings
>            );
> +        capabilities = concatStringsSep " " ([
> +          "CAP_NET_ADMIN"
> +        ] ++ (optionals (settings.lighthouse.serve_dns or false) [

Probably should still have this condition. If any port is < 1024 and > 0 we need CAP_NET_ADMIN.
