From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] themix-gui: init at 1.15.1
Date: Thu, 19 Oct 2023 07:20:36 +0000
Message-ID: <261960.rc1365029675@nixpkgs.nixlore.dev>
In-Reply-To: <261960.rc1365027896@nixpkgs.nixlore.dev>
References: <261960@nixpkgs.nixlore.dev> <261960.rc1365027896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261960#discussion_r1365029675
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/themix-gui/package.nix b/pkgs/by-name/th/themix-gui/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +let
> +  py = python3.withPackages (p: [
> +    p.pygobject3
> +  ]);
> +in
> +stdenv.mkDerivation rec {

Recursive attributes in `stdenv.mkDerivation` should be done with the `finalAttrs` pattern as described here https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
