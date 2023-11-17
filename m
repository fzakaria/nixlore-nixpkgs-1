From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.virt-firmware: init at 23.10
Date: Fri, 17 Nov 2023 02:07:57 +0000
Message-ID: <267914.rc1396591654@nixpkgs.nixlore.dev>
In-Reply-To: <267914.patch.3a2550adbf1c@nixpkgs.nixlore.dev>
References: <267914@nixpkgs.nixlore.dev> <267914.patch.3a2550adbf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267914#discussion_r1396591654
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virt-firmware/default.nix b/pkgs/development/python-modules/virt-firmware/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "a2b4c876e4b82951f89d349170e9e7dbe4ea7b277838c9e7376f802b9a75c6d3";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools

I think `setuptools` is a build time dependency, so it should go to `nativeBuildInputs`.
