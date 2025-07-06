From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semaphoreui: init at v2.19.17
Date: Sun, 06 Jul 2025 19:55:55 +0000
Message-ID: <422896.rc2188546547@nixpkgs.nixlore.dev>
In-Reply-To: <422896.patch.cc6a9f852444@nixpkgs.nixlore.dev>
References: <422896@nixpkgs.nixlore.dev> <422896.patch.cc6a9f852444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422896#discussion_r2188546547
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/semaphoreui.nix b/nixos/modules/services/web-apps/semaphoreui.nix
> @@ -0,0 +1,413 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

```suggestion

```
`with` at the top and of such a large scope decreases readability and allows for mistakes and/or unwanted overlaps with other scopes. Use `lib` everywhere or `inherit (lib)` in a `let..in` block whatever you need
