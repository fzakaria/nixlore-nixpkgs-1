From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: improve buildDotnetGlobalTool
Date: Tue, 03 Dec 2024 14:31:37 +0000
Message-ID: <361464.rc1867830622@nixpkgs.nixlore.dev>
In-Reply-To: <361464.rc1867805471@nixpkgs.nixlore.dev>
References: <361464@nixpkgs.nixlore.dev> <361464.rc1867805471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361464#discussion_r1867830622
X-GitHub-Login: corngood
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

I think most of this is suitable for 24.11, so I'd rather save this for a PR where we're doing mass changes.
