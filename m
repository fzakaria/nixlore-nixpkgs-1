From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 16:51:29 +0000
Message-ID: <385040.rc2006071055@nixpkgs.nixlore.dev>
In-Reply-To: <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2006071055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -175,6 +175,30 @@ let
> [...]
> +  # this is ever addressed in the future, the PHP application will send up the
> +  # proper directive. For now this fairly conservative CSP will restrict a lot
> +  # of potentially bad stuff as well as take in inventory of the features used.
> +  #
> +  # See: https://github.com/movim/movim/issues/314
> +  movimCSP = lib.concatStringsSep "; " [
> +    "default-src 'self'"
> +    "connect-src 'self'"

```suggestion
```
covered by default-src
