From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build error caused by pyside 6.7.0
Date: Thu, 23 May 2024 19:08:08 +0000
Message-ID: <313786.rc1612184144@nixpkgs.nixlore.dev>
In-Reply-To: <313786.patch.c06f44457943@nixpkgs.nixlore.dev>
References: <313786@nixpkgs.nixlore.dev> <313786.patch.c06f44457943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313786#discussion_r1612184144
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter-pyside-6.7.0.patch b/pkgs/development/tools/analysis/rizin/cutter-pyside-6.7.0.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/src/plugins/PluginManager.cpp
> ++++ b/src/plugins/PluginManager.cpp
> +@@ -215,7 +215,7 @@
> +     }
> +
> +     PythonToCppFunc pythonToCpp = Shiboken::Conversions::isPythonToCppPointerConvertible(
> +-            reinterpret_cast<SbkObjectType *>(SbkCutterBindingsTypes[SBK_CUTTERPLUGIN_IDX]),
> ++            reinterpret_cast<SbkObjectType *>(SbkCutterBindingsTypeStructs[SBK_CUTTERPLUGIN_IDX].type),

```suggestion
+            reinterpret_cast<SbkObjectType **>(SbkCutterBindingsTypeStructs)[SBK_CUTTERPLUGIN_IDX],
```
Otherwise, this will crash at runtime when trying to load a Python plugin.
