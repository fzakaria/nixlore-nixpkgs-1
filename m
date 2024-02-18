From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: don't login if image exists locally
Date: Sun, 18 Feb 2024 16:58:00 +0000
Message-ID: <288215.rc1493806185@nixpkgs.nixlore.dev>
In-Reply-To: <288215.patch.fd3fa9f2d3d3@nixpkgs.nixlore.dev>
References: <288215@nixpkgs.nixlore.dev> <288215.patch.fd3fa9f2d3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288215#discussion_r1493806185
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -255,7 +255,9 @@ let
>            ${cfg.backend} login \
>            ${container.login.registry} \
>            --username ${container.login.username} \
> -          --password-stdin < ${container.login.passwordFile}
> +          --password-stdin < ${container.login.passwordFile} \
> +          || ${cfg.backend} image inspect ${container.image} >/dev/null \ # check if image exist locally
> +          || echo "image doesn't exist locally and login failed" && exit 1

```suggestion
          || { echo "image doesn't exist locally and login failed" >&2 ; exit 1; }
```
