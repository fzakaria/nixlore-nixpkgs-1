From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gotify-server: support all config options and custom package
Date: Tue, 30 Jul 2024 14:25:56 +0000
Message-ID: <330956.rc1697067414@nixpkgs.nixlore.dev>
In-Reply-To: <330956.patch.0c2918fc912c@nixpkgs.nixlore.dev>
References: <330956@nixpkgs.nixlore.dev> <330956.patch.0c2918fc912c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330956#discussion_r1697067414
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotify-server.nix b/nixos/modules/services/web-apps/gotify-server.nix
> @@ -1,29 +1,63 @@
> [...]
> +in
> +{
> +  imports = [
> +    (lib.mkRemovedOptionModule [
> +      "services"
> +      "gotify"
> +      "port"
> +    ] "Use `services.gotify.environment.GOTIFY_SERVER_PORT` instead.")

Use `mkRenamedOptionModule`.
