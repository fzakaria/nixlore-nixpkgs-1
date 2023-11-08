From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeCAD with Python 3.11
Date: Wed, 08 Nov 2023 17:07:05 +0000
Message-ID: <263599.rc1386949051@nixpkgs.nixlore.dev>
In-Reply-To: <263599.patch.b3a7a2a38d4f@nixpkgs.nixlore.dev>
References: <263599@nixpkgs.nixlore.dev> <263599.patch.b3a7a2a38d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263599#discussion_r1386949051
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

Should we continue using isolated config defaults here (e.g. so argv doesn't get processed) and just set `config.use_environment = 1`?

Something like this instead of the above hunk:

```diff
diff --git a/src/Base/Interpreter.cpp b/src/Base/Interpreter.cpp
index 52c47168af..9966bd0013 100644
--- a/src/Base/Interpreter.cpp
+++ b/src/Base/Interpreter.cpp
@@ -554,7 +554,9 @@ void initInterpreter(int argc,char *argv[])
 {
     PyStatus status;
     PyConfig config;
     PyConfig_InitIsolatedConfig(&config);
+    config.isolated = 0;
+    config.use_environment = 1;
 
     status = PyConfig_SetBytesArgv(&config, argc, argv);
     if (PyStatus_Exception(status)) {
```

The above hunk does seem to run and also seems like it fixes #266246, but I'm not 100% confident in Python C API semantics here
