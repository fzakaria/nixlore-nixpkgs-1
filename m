From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeCAD with Python 3.11
Date: Thu, 09 Nov 2023 16:34:13 +0000
Message-ID: <263599.rc1388263484@nixpkgs.nixlore.dev>
In-Reply-To: <263599.rc1386949051@nixpkgs.nixlore.dev>
References: <263599@nixpkgs.nixlore.dev> <263599.rc1386949051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263599#discussion_r1388263484
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch b/pkgs/applications/graphics/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
> @@ -0,0 +1,60 @@
> [...]
> +--- a/src/Base/Interpreter.cpp
> ++++ b/src/Base/Interpreter.cpp
> +@@ -554,7 +554,7 @@ void initInterpreter(int argc,char *argv[])
> + {
> +     PyStatus status;
> +     PyConfig config;
> +-    PyConfig_InitIsolatedConfig(&config);
> ++    PyConfig_InitPythonConfig(&config);

Opened PR as #266498
