From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 20 Apr 2024 19:42:45 +0000
Message-ID: <303682.rc1573382886@nixpkgs.nixlore.dev>
In-Reply-To: <303682.patch.c74ce2482afe@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.patch.c74ce2482afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1573382886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -11,21 +80,32 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-iTs8bcCAR8lvN1tcKmwyB3CcFmqR1QpqdGqdER920rM=";
>    };
>  
> -  dontBuild = true;
> +  cmakeRules = "${vcpkgSource}/ports/imgui";
> +  postPatch = ''
> +    cp "$cmakeRules"/{CMakeLists.txt,*.cmake.in} ./

```suggestion
  postPatch = ''
    cp "${vcpkgSource}/ports/imgui"/{CMakeLists.txt,*.cmake.in} ./
```
