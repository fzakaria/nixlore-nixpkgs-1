From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Thu, 18 Jul 2024 15:12:36 +0000
Message-ID: <327902.rc1683027870@nixpkgs.nixlore.dev>
In-Reply-To: <327902.rc1682969855@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.rc1682969855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1683027870
X-GitHub-Login: jackyliu16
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

@Aleksanaa Is it similar to hooks? 
Something like if you contains that it will override the buildPhase ?
( I haven't found anything about it in https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/cmake.section.md )
