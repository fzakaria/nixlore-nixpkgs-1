From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Mon, 21 Oct 2024 16:36:31 +0000
Message-ID: <347867.rc1809145177@nixpkgs.nixlore.dev>
In-Reply-To: <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1809145177
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch b/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch
> @@ -89,42 +104,44 @@ index 30e3cfd..6d12a50 100644
> [...]
> +@@ -367,7 +367,7 @@ nvc_ldcache_update(struct nvc_context *ctx, const struct nvc_container *cnt)
>           if (validate_args(ctx, cnt != NULL) < 0)
>                   return (-1);
> -
> --        argv = (char * []){cnt->cfg.ldconfig, cnt->cfg.libs_dir, cnt->cfg.libs32_dir, NULL};
> +
> +-        argv = (char * []){cnt->cfg.ldconfig, "-f", "/etc/ld.so.conf", "-C", "/etc/ld.so.cache", cnt->cfg.libs_dir, cnt->cfg.libs32_dir, NULL};
>  +        argv = (char * []){cnt->cfg.ldconfig, "-f", "/tmp/ld.so.conf.nvidia-host", "-C", "/tmp/ld.so.cache.nvidia-host", cnt->cfg.libs_dir, cnt->cfg.libs32_dir, NULL};

fwiw this is not guaranteed to be writable either /tmp/ld.so.conf.nvidia-host
EDIT: but it's existing code
