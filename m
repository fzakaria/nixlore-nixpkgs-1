From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Tue, 13 Aug 2024 09:36:03 +0000
Message-ID: <329836.rc1714985772@nixpkgs.nixlore.dev>
In-Reply-To: <329836.patch.1b6efd0fca4d@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev> <329836.patch.1b6efd0fca4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#discussion_r1714985772
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch b/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch
> @@ -1,20 +1,20 @@
> [...]
> +     COMPONENT dev)
> +-  install(
> +-    FILES ${PROJECT_SOURCE_DIR}/cmake/Modules/FindCUDAToolkit.cmake
> +-    DESTINATION share/cmake/Caffe2/
> +-    COMPONENT dev)
> +   install(
> +     FILES ${PROJECT_SOURCE_DIR}/cmake/Modules/FindCUSPARSELT.cmake
> +     DESTINATION share/cmake/Caffe2/

THat said, I do not think we want to be installing any of the vendored cmake files. It's strange we're not deleting findcusparselt.cmake (doesn't have to be addressed in this pr)
