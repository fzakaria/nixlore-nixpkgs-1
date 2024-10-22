From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 17:58:59 +0000
Message-ID: <350296.rc1811161055@nixpkgs.nixlore.dev>
In-Reply-To: <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1811161055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
> @@ -103,8 +103,9 @@ in buildGoModule rec {
>      cp -R $src/pkg/status/templates $out/share/datadog-agent
>  
>      wrapProgram "$out/bin/agent" \
> -      --set PYTHONPATH "$out/${python.sitePackages}"'' + lib.optionalString withSystemd '' \
> -      --prefix LD_LIBRARY_PATH : '' + lib.makeLibraryPath [ (lib.getLib systemd) rtloader ];
> +      --set PYTHONPATH "$out/${python.sitePackages}"''
> +      + lib.optionalString withSystemd " --prefix LD_LIBRARY_PATH : "
> +      + lib.makeLibraryPath [ (lib.getLib systemd) rtloader ];

This looks misleading. It only works because `makeLibraryPath` ignores `null`s:

```suggestion
      + lib.optionalString withSystemd " --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ (lib.getLib systemd) rtloader ]}"
```
