From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vrcadvert: .NET 6 -> .NET 8
Date: Wed, 18 Dec 2024 19:33:51 +0000
Message-ID: <365007.rc1890742694@nixpkgs.nixlore.dev>
In-Reply-To: <365007.rc1887002168@nixpkgs.nixlore.dev>
References: <365007@nixpkgs.nixlore.dev> <365007.rc1887002168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365007#discussion_r1890742694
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

Pinning it is fine, but you'll want to pin it to the actual runtime being passed to `dotnet-runtime`.  If you're passing an SDK there it's not going to work because the sdk versions are different.   In that case you can use `dotnet-sdk.runtime.version`.

```
nix-repl> dotnet-sdk_8.version
"8.0.404"
nix-repl> dotnet-runtime_8.version
"8.0.11"
nix-repl> dotnet-sdk_8.runtime.version
"8.0.11"
```
