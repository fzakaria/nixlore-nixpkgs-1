From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Proxy-ns package and services.networking.proxy-ns
Date: Mon, 23 Jun 2025 01:48:22 +0000
Message-ID: <416571.rc2160585302@nixpkgs.nixlore.dev>
In-Reply-To: <416571.patch.c59f1d62cd19@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev> <416571.patch.c59f1d62cd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571#discussion_r2160585302
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
> @@ -0,0 +1,74 @@
> [...]
> +        // _enable
> +      else
> +        { };
> +    security.wrappers.proxy-ns = {
> +      source = "${cfg.package}/bin/proxy-ns";
> +      owner = "root";
> +      group = "root";
> +      capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";

Is this too much? Does it really need `cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin`?
