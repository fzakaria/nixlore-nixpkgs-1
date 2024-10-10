From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fido2-manage: init at 0-unstable-2024-09-24
Date: Thu, 10 Oct 2024 11:04:54 +0000
Message-ID: <347516.rc1795215913@nixpkgs.nixlore.dev>
In-Reply-To: <347516.patch.d68123916992@nixpkgs.nixlore.dev>
References: <347516@nixpkgs.nixlore.dev> <347516.patch.d68123916992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347516#discussion_r1795215913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    + lib.optionalString stdenv.isDarwin ''
> +      substituteInPlace ./CMakeLists.txt \
> +        --replace-fail "/\''${CMAKE_INSTALL_LIBDIR}" "/lib"
> +    '';
> +
> +  postInstall =
> +    lib.optionalString stdenv.isLinux ''
> +      install $src/fido2-manage.sh $out/bin/${pname}

Please don't substitute pname for the binary path, just hardcode the string instead
