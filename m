From: "mynameisbogdan" <mynameisbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 10 Jun 2025 17:06:57 +0000
Message-ID: <384974.rc2138390336@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r2138390336
X-GitHub-Login: mynameisbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +  dotnetFlags = [
> +    "--property:TargetFramework=net8.0"
> +    "--property:EnableAnalyzers=false"
> +    "--property:SentryUploadSymbols=false" # Fix Sentry upload failed warnings
> +    # Override defaults in src/Directory.Build.props that use current time.
> +    "--property:Copyright=Copyright 2014-2025 radarr.video (GNU General Public v3)"
> +    "--property:AssemblyVersion=${version}"
> +    "--property:AssemblyConfiguration=main"

Radarr's stable branch is `master`, not `main` like Sonarr.

```suggestion
    "--property:AssemblyConfiguration=master"
```
