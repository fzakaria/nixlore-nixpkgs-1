From: "yemouu" <yemouu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: error while loading secretFile
Date: Thu, 20 Mar 2025 08:13:47 +0000
Message-ID: <386112.c2739528576@nixpkgs.nixlore.dev>
In-Reply-To: <386112@nixpkgs.nixlore.dev>
References: <386112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386112#issuecomment-2739528576
X-GitHub-Login: yemouu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue as well, in the [documentation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/nextcloud.md) for the module, this error is mentioned and it seems a workaround is to set the `realpath_cache_size` to `0`:

```nix
services.nextcloud.phpOptions."realpath_cache_size" = "0";
```
