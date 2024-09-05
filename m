From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicard-cups-driver: init at 1.4.0
Date: Thu, 05 Sep 2024 14:15:55 +0000
Message-ID: <338852.rc1745632132@nixpkgs.nixlore.dev>
In-Reply-To: <338852.patch.573794c4f9be@nixpkgs.nixlore.dev>
References: <338852@nixpkgs.nixlore.dev> <338852.patch.573794c4f9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338852#discussion_r1745632132
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicard-cups-driver/package.nix b/pkgs/by-name/ma/magicard-cups-driver/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ cups ];
> +
> +  # Replace the supplied cmake generated makefile (which is useless on a different machine)
> +  # with a modified CMakeLists.txt taken from v1.3.4 of the driver
> +  # (available here https://techs.magicard.com/linux/v1.3.4/magicard_ltd-linux_driver-1.3.4.tar.gz)
> +  postPatch = ''
> +    ln -s ${./CMakeLists.txt} CMakeLists.txt

Perhaps instead of vendoring the entire CMakeLsits file and making the code opaque we could just add a patch modifying the 1.3.4 one
