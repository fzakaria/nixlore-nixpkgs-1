From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeCAD with Python 3.11
Date: Wed, 01 Nov 2023 11:21:35 +0000
Message-ID: <263599.rc1378672688@nixpkgs.nixlore.dev>
In-Reply-To: <263599.rc1376447457@nixpkgs.nixlore.dev>
References: <263599@nixpkgs.nixlore.dev> <263599.rc1376447457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263599#discussion_r1378672688
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -128,8 +128,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # Python >=3.11 support initializes using the "isolated" config
> +  # way which ignores environment variables. As an alternative we
> +  # could provide all our python packages with the `-P` cli option.
> +  # As of 2023-10-26 HEAD of the main branch (as well as 0.21)
> +  # still requires both of these modifications.
>    preConfigure = ''
>      sed '/putenv("PYTHONPATH/d' -i src/Main/MainGui.cpp
> +    sed 's/PyConfig_InitIsolatedConfig/PyConfig_InitPythonConfig/' -i src/Base/Interpreter.cpp

Would this be the correct patch?
```diff
diff --git a/src/Base/Interpreter.cpp b/src/Base/Interpreter.cpp
index f9853c1659..3a442daf58 100644
--- a/src/Base/Interpreter.cpp
+++ b/src/Base/Interpreter.cpp
@@ -556,7 +556,7 @@ void initInterpreter(int argc,char *argv[])
 {
     PyStatus status;
     PyConfig config;
-    PyConfig_InitIsolatedConfig(&config);
+    PyConfig_InitPythonConfig(&config);

     status = PyConfig_SetBytesArgv(&config, argc, argv);
     if (PyStatus_Exception(status)) {
diff --git a/src/Main/MainGui.cpp b/src/Main/MainGui.cpp
index 48ae847ef4..28813df383 100644
--- a/src/Main/MainGui.cpp
+++ b/src/Main/MainGui.cpp
@@ -112,17 +112,14 @@ int main( int argc, char ** argv )
     // See https://forum.freecad.org/viewtopic.php?f=18&t=20600
     // See Gui::Application::runApplication()
     putenv("LC_NUMERIC=C");
-    putenv("PYTHONPATH=");
 #elif defined(FC_OS_MACOSX)
     (void)QLocale::system();
-    putenv("PYTHONPATH=");
 #elif defined(__MINGW32__)
     const char* mingw_prefix = getenv("MINGW_PREFIX");
     const char* py_home = getenv("PYTHONHOME");
     if (!py_home && mingw_prefix)
         _putenv_s("PYTHONHOME", mingw_prefix);
 #else
-    _putenv("PYTHONPATH=");
     // https://forum.freecad.org/viewtopic.php?f=4&t=18288
     // https://forum.freecad.org/viewtopic.php?f=3&t=20515
     const char* fc_py_home = getenv("FC_PYTHONHOME");
```
For some reason it does not work when I overlay it in my flake based setup, but that might as well be just me messing up the overlay itself, as the eval error is the same as without the overlay :thinking:
