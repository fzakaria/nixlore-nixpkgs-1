From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parse-changelog: init at 0.6.17
Date: Thu, 23 Jan 2025 19:23:36 +0000
Message-ID: <376169.rc1927568266@nixpkgs.nixlore.dev>
In-Reply-To: <376169.patch.2029921253df@nixpkgs.nixlore.dev>
References: <376169@nixpkgs.nixlore.dev> <376169.patch.2029921253df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376169#discussion_r1927568266
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parse-changelog/package.nix b/pkgs/by-name/pa/parse-changelog/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-VfwUga2cmRIFB2wsejqpzgCr/gXzNXwF2tjcyP06KFc=";
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = parse-changelog; };
> +    updateScript = nix-update-script { };
> +  };

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };
```
