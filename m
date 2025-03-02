From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 15:44:34 +0000
Message-ID: <386368.rc1976657297@nixpkgs.nixlore.dev>
In-Reply-To: <386368.r2652747776@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.r2652747776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1976657297
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/limine/limine.nix b/nixos/tests/limine/limine.nix
> @@ -0,0 +1,25 @@
> +{ lib, ... }:
> +{
> +  name = "limine";
> +  meta = with lib.maintainers; {
> +    maintainers = [

Another minor nitpick: In this and other tests, consider moving `with lib.maintainers;` to right before the maintainer array instead. You can also collapse this to `meta.maintainers = with lib.maintainers; [ ... ];` since there are no other attributes. You may also add phip1611 and I here. We may consider creating a limine team if this becomes unwieldy but that should be discussed after this is merged.
