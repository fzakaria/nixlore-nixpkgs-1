From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Wed, 12 Aug 2026 12:53:21 +0000
Message-ID: <417565.rc3766559429@nixpkgs.nixlore.dev>
In-Reply-To: <417565.patch.0dec05fee112@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev> <417565.patch.0dec05fee112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#discussion_r3766559429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-toolbox/package.nix b/pkgs/by-name/mc/mcp-toolbox/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  # ./tests holds per-source integration suites that need live databases/cloud credentials
> +  excludedPackages = [ "./tests" ];
> +
> +  checkFlags =
> +    let
> +      # skip tests that have network issues on MacOS
> +      skippedTests = [

```suggestion
      skippedTests = lib.optionals stdenv.hostPlatform.isDarwin [
```
