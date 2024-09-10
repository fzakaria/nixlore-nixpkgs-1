From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Tue, 10 Sep 2024 15:12:15 +0000
Message-ID: <324018.rc1752176713@nixpkgs.nixlore.dev>
In-Reply-To: <324018@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1752176713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/osgqt/package.nix b/pkgs/development/libraries/osgqt/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-DOpenGL_GL_PREFERENCE=GLVND"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace \
> +      "FIND_PACKAGE(Qt5Widgets REQUIRED)" \
> +      "FIND_PACKAGE(Qt5Widgets REQUIRED)
> +       FIND_PACKAGE(Qt5OpenGL REQUIRED)"

```suggestion
    substituteInPlace CMakeLists.txt --replace-fail \
      "FIND_PACKAGE(Qt5Widgets REQUIRED)" \
      "FIND_PACKAGE(Qt5Widgets REQUIRED)
       FIND_PACKAGE(Qt5OpenGL REQUIRED)"
```
