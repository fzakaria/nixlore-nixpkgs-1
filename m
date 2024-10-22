From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 18:43:06 +0000
Message-ID: <350296.rc1811215753@nixpkgs.nixlore.dev>
In-Reply-To: <350296.rc1811161055@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.rc1811161055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1811215753
X-GitHub-Login: piegamesde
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

Yeah I found that code fishy as well, but kept it like the original code for a start
