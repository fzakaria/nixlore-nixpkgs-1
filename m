From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Sat, 09 Mar 2024 06:30:35 +0000
Message-ID: <286134.rc1518490200@nixpkgs.nixlore.dev>
In-Reply-To: <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1518490200
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bililiverecorder/default.nix b/pkgs/servers/bililiverecorder/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    pname = "bililiverecorder";
>  
> -  dotnet = with dotnetCorePackages; combinePackages [
> -    runtime_6_0
> -    aspnetcore_6_0
> +  dotnet = with dotnetPackages_6; combinePackages [
> +    runtime
> +    aspnetcore

I know this is how the package was initially conceived, but aspnetcore already implies runtime, it's just runtime with the extra things needed for ASP.NET Core, no?
