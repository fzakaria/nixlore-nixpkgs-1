From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Sat, 05 Oct 2024 13:41:17 +0000
Message-ID: <345558.rc1788597926@nixpkgs.nixlore.dev>
In-Reply-To: <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev> <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#discussion_r1788597926
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    makeBinaryWrapper
> +  ];
> +
> +  cmakeFlags = [
> +    # must specify the full path to `libstdoutisatty.so` in the nix store
> +    "-DCMAKE_C_FLAGS=-DLIB_FILE='\"${placeholder "out"}/lib/libstdoutisatty.so\"'"

```suggestion
    (lib.cmakeFeature "CMAKE_C_FLAGS" "-DLIB_FILE='\"${placeholder "out"}/lib/libstdoutisatty.so\"'")
```
