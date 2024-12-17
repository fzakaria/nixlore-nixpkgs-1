From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vrcadvert: .NET 6 -> .NET 8
Date: Tue, 17 Dec 2024 17:44:52 +0000
Message-ID: <365007.rc1888958907@nixpkgs.nixlore.dev>
In-Reply-To: <365007.rc1887002168@nixpkgs.nixlore.dev>
References: <365007@nixpkgs.nixlore.dev> <365007.rc1887002168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365007#discussion_r1888958907
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcadvert/deps.nix b/pkgs/by-name/vr/vrcadvert/deps.nix
> @@ -8,11 +8,81 @@
> [...]
> +  })
> +  (fetchNuGet {
> +    pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
> +    version = "6.0.36";
> +    hash = "sha256-JQULJyF0ivLoUU1JaFfK/HHg+/qzpN7V2RR2Cc+WlQ4=";
> +  })
> +  (fetchNuGet {
> +    pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";

It looks like got rid of AspNetCore, but not NETCore?

I wonder if you need something like `-p:RuntimeFrameworkVersion=${dotnet-runtime.version}`?
