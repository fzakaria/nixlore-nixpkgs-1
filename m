From: "mynameisbogdan" <mynameisbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: build from sources
Date: Tue, 10 Jun 2025 15:17:52 +0000
Message-ID: <413906.rc2138181604@nixpkgs.nixlore.dev>
In-Reply-To: <413906.patch.b3716e06fc33@nixpkgs.nixlore.dev>
References: <413906@nixpkgs.nixlore.dev> <413906.patch.b3716e06fc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413906#discussion_r2138181604
X-GitHub-Login: mynameisbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
> @@ -1,100 +1,202 @@
> [...]
> +  dotnetFlags = [
> +    "--property:TargetFramework=net8.0"
> +    "--property:EnableAnalyzers=false"
> +    "--property:SentryUploadSymbols=false" # Fix Sentry upload failed warnings
> +    # Override defaults in src/Directory.Build.props that use current time.
> +    "--property:Copyright=Copyright 2014-2025 prowlarr.com (GNU General Public v3)"
> +    "--property:AssemblyVersion=${version}"
> +    "--property:AssemblyConfiguration=main"

Prowlarr uses `master`, not `main` like Sonarr. 

```suggestion
    "--property:AssemblyConfiguration=master"
```
