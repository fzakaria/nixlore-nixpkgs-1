From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-away: init module
Date: Fri, 01 Aug 2025 00:50:08 +0000
Message-ID: <414594.rc2246643340@nixpkgs.nixlore.dev>
In-Reply-To: <414594.rc2246563275@nixpkgs.nixlore.dev>
References: <414594@nixpkgs.nixlore.dev> <414594.rc2246563275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414594#discussion_r2246643340
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-away.nix b/nixos/modules/services/networking/go-away.nix
> @@ -0,0 +1,257 @@
> [...]
> +
> +  config = lib.mkIf (enabledInstances != { }) {
> +    environment.etc = lib.mapAttrs' (
> +      name: instance:
> +      lib.nameValuePair (policyEtcPath name) ({
> +        source = policyFile name instance;
> +      })
> +    ) enabledInstances;

I think it's neat to expose the current config below /etc/ for browsing it.

If it supports reloads, then source file needs to be added to `reloadTriggers`, since the target symlink won't trigger reloads.
