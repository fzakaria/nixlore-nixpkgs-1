From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wg-access-server: bugfix missing cfg dns.enabled
Date: Fri, 01 Nov 2024 17:20:09 +0000
Message-ID: <352839.rc1826093168@nixpkgs.nixlore.dev>
In-Reply-To: <352839.rc1826050021@nixpkgs.nixlore.dev>
References: <352839@nixpkgs.nixlore.dev> <352839.rc1826050021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352839#discussion_r1826093168
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
> @@ -104,7 +104,7 @@ in
>          let
>            capabilities = [
>              "CAP_NET_ADMIN"
> -          ] ++ lib.optional cfg.settings.dns.enabled "CAP_NET_BIND_SERVICE";
> +          ] ++ lib.optional cfg.settings.dns.enable "CAP_NET_BIND_SERVICE";

Pure technically, the RFC42 compliance is right here.
But this will make a lot of people trip. PR updated.
