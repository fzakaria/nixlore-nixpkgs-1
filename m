From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Fri, 23 Aug 2024 10:53:18 +0000
Message-ID: <327902.rc1728782004@nixpkgs.nixlore.dev>
In-Reply-To: <327902.rc1682969855@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.rc1682969855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1728782004
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i -e 's$include(CDeploy)$$' CMakeLists.txt
> +    sed -i -e 's$install_deploy_export()$$' CMakeLists.txt
> +  '';
> +
> +  buildInputs = [
> +    cmake

Please move it to `nativeBuildInputs`.
If you want to know more, see https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies
