From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kulala-fmt: 1.4.0 -> 2.10.0
Date: Thu, 20 Mar 2025 20:03:36 +0000
Message-ID: <391575.rc2006363856@nixpkgs.nixlore.dev>
In-Reply-To: <391575.patch.cb9e77237352@nixpkgs.nixlore.dev>
References: <391575@nixpkgs.nixlore.dev> <391575.patch.cb9e77237352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391575#discussion_r2006363856
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
> @@ -1,29 +1,28 @@
> [...]
> +  npmDepsHash = "sha256-g9WfaOPFvZYhqH645Ir6AHvLtCNdHf/RtJHZUqPnSXc=";
>  
> -  ldflags = [
> -    "-s"
> -    "-w"
> -    "-X github.com/mistweaverco/kulala-fmt/cmd/kulalafmt.VERSION=${version}"
> -  ];
> +  passthru.updateScript = nix-update-script { };

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
  versionCheckProgramArg = "--version";

  passthru.updateScript = nix-update-script { };
```
