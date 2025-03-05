From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 05 Mar 2025 11:39:48 +0000
Message-ID: <387274.rc1981243140@nixpkgs.nixlore.dev>
In-Reply-To: <387274.rc1981236992@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.rc1981236992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r1981243140
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,291 @@
> [...]
> +          };
> +          http.issuer = mkOption {
> +            type = types.str;
> +            default = "http://[::]:8080/";
> +          };
> +          http.trusted_proxies = mkOption {
> +            type = types.listOf (types.str);
> +            default = [ "192.168.0.0/16" "172.16.0.0/12" "10.0.0.0/10" "127.0.0.1/8" "fd00::/8" "::1/128" ];

Took this default from [upstream docs](https://element-hq.github.io/matrix-authentication-service/setup/reverse-proxy.html?highlight=trusted#x-forwarded-for-header), will fix.
