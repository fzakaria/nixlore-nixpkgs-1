From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyan: init at 0.3.1
Date: Mon, 27 Jan 2025 07:11:53 +0000
Message-ID: <373312.rc1930064710@nixpkgs.nixlore.dev>
In-Reply-To: <373312.patch.62de26dd8832@nixpkgs.nixlore.dev>
References: <373312@nixpkgs.nixlore.dev> <373312.patch.62de26dd8832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373312#discussion_r1930064710
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nyan/package.nix b/pkgs/by-name/ny/nyan/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [
> +    flex
> +  ];
> +
> +  nativeInstallCheckHooks = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/nyancat";
  doInstallCheck = true;
```
Anyway, I tested locally and the hook fails.
The program does not offer a way to print the version apparently.
