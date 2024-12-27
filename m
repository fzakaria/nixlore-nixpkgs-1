From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: support rootless containers & healthchecks
Date: Fri, 27 Dec 2024 15:26:08 +0000
Message-ID: <368565.rc1898576788@nixpkgs.nixlore.dev>
In-Reply-To: <368565.patch.7d443d378b07@nixpkgs.nixlore.dev>
References: <368565@nixpkgs.nixlore.dev> <368565.patch.7d443d378b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368565#discussion_r1898576788
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -280,6 +284,43 @@ let
> [...]
> +            types.submodule {
> +              options = {
> +                sdnotify = mkOption {
> +                  default = "conmon";
> +                  type = types.enum [
> +                    "conmon"
> +                    "healthy"
> +                    "container"

Note: this probably requires some testing before merging. I haven't really verified if all the settings are correct for this case.
