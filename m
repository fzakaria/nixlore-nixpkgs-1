From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix-watch-store: allow to set a signing key
Date: Sat, 23 Dec 2023 16:08:35 +0000
Message-ID: <276294.rc1435640822@nixpkgs.nixlore.dev>
In-Reply-To: <276294.patch.25e5dfd14258@nixpkgs.nixlore.dev>
References: <276294@nixpkgs.nixlore.dev> <276294.patch.25e5dfd14258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276294#discussion_r1435640822
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-watch-store.nix b/nixos/modules/services/system/cachix-watch-store.nix
> @@ -69,6 +77,7 @@ in
>          DynamicUser = true;
>          LoadCredential = [
>            "cachix-token:${toString cfg.cachixTokenFile}"
> +          "signing-key:${toString cfg.signingKeyFile}"

this should probably be inside a mkIf considering the type can also be null.
