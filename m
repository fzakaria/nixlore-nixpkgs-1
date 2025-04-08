From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Tue, 08 Apr 2025 08:39:49 +0000
Message-ID: <346940.rc2032696341@nixpkgs.nixlore.dev>
In-Reply-To: <346940.rc2032588725@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.rc2032588725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2032696341
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amazon.nix b/nixos/modules/image/amazon.nix
> @@ -0,0 +1,118 @@
> [...]
> +let
> +  cfg = config.image.amazon;
> +in
> +{
> +  imports = [ ./repart.nix ];
> +  options = {
> +    image.amazon = {
> +      bootMode = lib.mkOption {

Ah yes, absolutely. That's a good comment to add IMO. It just can be confusing if there's a dedicated option for an upstream feature but there's a mismatch in supported values.
