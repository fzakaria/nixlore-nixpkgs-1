From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:44:30 +0000
Message-ID: <386013.rc1976418242@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.5da710d274e7@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.5da710d274e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976418242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -0,0 +1,283 @@
> [...]
> +            };
> +
> +            ENABLE_USER_REGISTRATION = lib.mkOption {
> +              type = lib.types.bool;
> +              description = ''
> +                When true, any user will be able to register. When false, user self-signup is disabled after the first user is registered. Subsequent users must be created by a superuser on the backend and organization invitations may only be sent to existing users.
> +              '';
> +              default = true;

We should probably default this to false to disallow open registrations. I think we so this similar in other modules.
