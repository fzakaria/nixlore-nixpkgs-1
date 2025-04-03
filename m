From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 03 Apr 2025 00:15:25 +0000
Message-ID: <387274.rc2025809119@nixpkgs.nixlore.dev>
In-Reply-To: <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r2025809119
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,443 @@
> [...]
> +                    '';
> +                  };
> +                  binds = mkOption {
> +                    type = types.listOf (
> +                      types.submodule {
> +                        freeformType = format.type;
> +                        options = {
> +                          host = mkOption {

Would be great to have the socket option here (https://element-hq.github.io/matrix-authentication-service/reference/configuration.html#httplisteners)

edit: ah, this already has freeformType but for you to be able to set these host and port should be nullable
