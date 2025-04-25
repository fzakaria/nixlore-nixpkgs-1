From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardrop: init at 1.2.1
Date: Fri, 25 Apr 2025 20:01:14 +0000
Message-ID: <350713.rc2060816375@nixpkgs.nixlore.dev>
In-Reply-To: <350713.rc1867745044@nixpkgs.nixlore.dev>
References: <350713@nixpkgs.nixlore.dev> <350713.rc1867745044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350713#discussion_r2060816375
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    patches = [ ./csproj-build.patch ];
> +
> +    projectFile = "Stardrop/Stardrop.csproj";
> +    executables = [ "Stardrop" ];
> +
> +    dotnet-sdk = dotnetCorePackages.sdk_7_0;
> +    dotnet-runtime = dotnetCorePackages.runtime_7_0;

@Adda0 Patching .NET 8 support for Stardrop requires upgrading from Avalonia 10 to 11, which seems to introduce several breaking changes, mainly https://github.com/AvaloniaUI/Avalonia/discussions/11793.
I will look into this with the help of https://docs.avaloniaui.net/docs/stay-up-to-date/upgrade-from-0.10.
