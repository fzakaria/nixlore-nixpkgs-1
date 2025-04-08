From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Tue, 08 Apr 2025 07:38:52 +0000
Message-ID: <346940.rc2032588725@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2032588725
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

If we don't want to support `legacy-bios`, a short comment explaining why would be nice. It's still the default for AMD & Intel instances according to https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-boot.html
