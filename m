From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsrm: init at 0-unstable-2020-11-05
Date: Fri, 18 Oct 2024 06:39:25 +0000
Message-ID: <343085.rc1805952536@nixpkgs.nixlore.dev>
In-Reply-To: <343085.patch.67f4b8f4ac9b@nixpkgs.nixlore.dev>
References: <343085@nixpkgs.nixlore.dev> <343085.patch.67f4b8f4ac9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343085#discussion_r1805952536
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsrm/package.nix b/pkgs/by-name/li/libsrm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "7db2df68147ea07c93be0973fb04da7e4bbdaa11";
> +    hash = "sha256-FYKlu9MqXjVr6eiHYOPsypypXmQtC8mlfCf0G9Lbt94=";
> +  };
> +
> +  postPatch = ''
> +    echo "install(TARGETS srm DESTINATION lib)" >> libsrm/CMakeLists.txt
> +    echo "install(TARGETS srm_test DESTINATION bin)" >> libsrm/CMakeLists.txt
> +    cd libsrm

```suggestion
    echo "install(TARGETS srm DESTINATION lib)" >> CMakeLists.txt
    echo "install(TARGETS srm_test DESTINATION bin)" >> CMakeLists.txt
```
I think you can set `sourceRoot = "libsrm";` to do this automatically. Package LGTM otherwise.
