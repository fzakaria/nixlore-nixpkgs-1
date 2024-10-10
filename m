From: "Srylax" <Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fido2-manage: init at 0-unstable-2024-09-24
Date: Thu, 10 Oct 2024 16:12:25 +0000
Message-ID: <347516.rc1795742116@nixpkgs.nixlore.dev>
In-Reply-To: <347516.rc1795215913@nixpkgs.nixlore.dev>
References: <347516@nixpkgs.nixlore.dev> <347516.rc1795215913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347516#discussion_r1795742116
X-GitHub-Login: Srylax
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

I removed all pname references. Just for my understanding: what is the reasoning behind this? Evaluation time?
