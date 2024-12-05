From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Thu, 05 Dec 2024 00:10:01 +0000
Message-ID: <349537.rc1870443869@nixpkgs.nixlore.dev>
In-Reply-To: <349537.rc1870138742@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.rc1870138742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1870443869
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -7,6 +7,53 @@ let
>  
>    defaultBackend = options.virtualisation.oci-containers.backend.default;
>  
> +  capabilities = [

It was supposed to be used to validate the cap add and cap drop options but it turns out it's not necessary since providing a nonexistent option will cause the service to fail to start. I'll remove it
