From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcon-cli: init at 1.7.0
Date: Mon, 16 Jun 2025 01:27:37 +0000
Message-ID: <417108.rc2148907837@nixpkgs.nixlore.dev>
In-Reply-To: <417108.patch.752d6a93ba9f@nixpkgs.nixlore.dev>
References: <417108@nixpkgs.nixlore.dev> <417108.patch.752d6a93ba9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417108#discussion_r2148907837
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcon-cli/package.nix b/pkgs/by-name/rc/rcon-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  subPackages = [ "cmd/gorcon" ];
> +
> +  ldflags = [
> +    "-X main.Version=${version}"
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = lazygit; };

```suggestion
    tests.version = testers.testVersion { package = lazygit; };
```
why lazygit but also versionCheckHook is preferred here instead
