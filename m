From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Mon, 02 Jun 2025 16:10:52 +0000
Message-ID: <347353.rc2121606950@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2119629978@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2119629978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2121606950
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,224 @@
> [...]
> +
> +    secretsFile = mkOption {
> +      type = types.str // {
> +        # We don't want users to be able to pass a path literal here but
> +        # it should look like a path.
> +        check = it: lib.isString it && lib.types.path.check it;
> +      };
> +      example = "/run/secrets/linkwarden";

I agree that accepting multiple files would be useful. Also, I'm not sure if there's any policy on this but maybe it could be named `environmentFile(s)` instead of `secretsFile(s)`? I feel like that would be simpler and more explicit because, well, that's what it is. It doesn't get any special "secrets" treatment.
