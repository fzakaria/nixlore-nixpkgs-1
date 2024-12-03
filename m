From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: improve buildDotnetGlobalTool
Date: Tue, 03 Dec 2024 14:17:05 +0000
Message-ID: <361464.rc1867805471@nixpkgs.nixlore.dev>
In-Reply-To: <361464.patch.04f1c8b4eab2@nixpkgs.nixlore.dev>
References: <361464@nixpkgs.nixlore.dev> <361464.patch.04f1c8b4eab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361464#discussion_r1867805471
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
> @@ -1,53 +1,79 @@
> [...]
> +      useDotnetFromEnv = true;
> +
> +      dontBuild = true;
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        dotnet tool install --tool-path $out/lib/${pname} ${nugetName}

It'd be nice to include the `--version` flag, because pre-release packages don't work with the current global tools builder.
Up to you if you want to do so in this PR or not though.
```suggestion
        dotnet tool install --tool-path $out/lib/${pname} --version ${version} ${nugetName}
```
