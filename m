From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 27 Oct 2024 19:41:50 +0000
Message-ID: <351734.rc1818168019@nixpkgs.nixlore.dev>
In-Reply-To: <351734.patch.e4f2f9dd22db@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.patch.e4f2f9dd22db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1818168019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh b/pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh
> @@ -21,4 +24,4 @@ EOF
>      echo "Finished executing pythonOutputDistPhase"
>  }
>  
> -preFixupPhases+=" pythonOutputDistPhase"
> +appendToVar preFixupPhases pythonOutputDistPhase

regarding the `*Phases` commit, I guess there is a misunderstanding. I think we should fix the following at the same time:

```
pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh:preFixupPhases+=" gappsWrapperArgsHook"
pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh:    preFixupPhases+=" dotnetFixupHook"
pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh:preFixupPhases+=" pythonOutputDistPhase"
pkgs/development/libraries/glib/setup-hook.sh:    preFixupPhases+=" "
pkgs/development/libraries/glib/setup-hook.sh:    preFixupPhases+=" glibPreFixupPhase"
pkgs/development/libraries/gobject-introspection/setup-hook.sh:    preFixupPhases+=" "
pkgs/development/libraries/gobject-introspection/setup-hook.sh:    preFixupPhases+=" giDiscoverSelf"
pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh:preFixupPhases+=" qtOwnPathsHook"
pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh:    preFixupPhases+=" qtOwnPathsHook"
pkgs/development/ada-modules/gprbuild/gpr-project-darwin-rpath-hook.sh:preFixupPhases+=" fixGprProjectDarwinRpath"
```

Once we have that, all `*Phases` will be consistently handled via `appendToVar`.
