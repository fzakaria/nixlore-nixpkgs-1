From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainstem: init at 2.10.5
Date: Tue, 09 Apr 2024 13:45:47 +0000
Message-ID: <302833.rc1557659158@nixpkgs.nixlore.dev>
In-Reply-To: <302833.patch.ea9ad6758f16@nixpkgs.nixlore.dev>
References: <302833@nixpkgs.nixlore.dev> <302833.patch.ea9ad6758f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302833#discussion_r1557659158
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainstem/package.nix b/pkgs/by-name/br/brainstem/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    SUBSYSTEM=="tty", ATTRS{idVendor}=="10c4", ATTRS{idProduct}=="ea60", TAG+="uaccess"
> +    KERNEL=="hidraw*", ATTRS{idVendor}=="1fc9", ATTRS{idProduct}=="0130", TAG+="uaccess"
> +  '';
> +
> +  src = fetchurl {
> +    url = "https://acroname.com/sites/default/files/software/brainstem_sdk/${version}/brainstem_sdk_${version}_Ubuntu_LTS_22.04_x86_64.tgz";
> +    hash = "sha256-w6bz2izhvhXDM8UwdfHsqD1QNss/KzDFV/ZiqtVN0Xg=";
> +  };

Do we prefer to hash the tar over hashing the unpacked directory (`fetchzip`)?
