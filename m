From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Tue, 13 May 2025 21:07:19 +0000
Message-ID: <406847.rc2087635324@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2087585158@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2087585158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2087635324
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ente/default.nix b/nixos/tests/ente/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    {
> +      environment.systemPackages = [ pkgs.minio-client ];
> +      services.minio = {
> +        enable = true;
> +        inherit rootCredentialsFile;
> +      };
> +
> +      networking.firewall.allowedTCPPorts = [

Yes, this is needed to access minio from the second node - I guess most other tests are just single node tests. We could argue about whether port 80 and 443 are needed but I included them for completeness.
