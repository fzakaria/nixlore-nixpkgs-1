From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: allow fetching nuget dependencies at compile time
Date: Mon, 27 May 2024 03:38:31 +0000
Message-ID: <314990.rc1615436400@nixpkgs.nixlore.dev>
In-Reply-To: <314990.patch.5a573fbe06ca@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev> <314990.patch.5a573fbe06ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990#discussion_r1615436400
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
> @@ -39,6 +42,12 @@ in
>      }
>      ./dotnet-configure-hook.sh;
>  
> +  dotnetValidateLockfileHook =  makeSetupHook
> +    {
> +      name = "dotnet-validate-lockfile-hook";
> +      deps = [ jq ];

Depreciated; replace with propagagedBuildInputs
