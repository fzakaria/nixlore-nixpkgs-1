From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpls: init at 0.12.0
Date: Sat, 15 Feb 2025 20:52:15 +0000
Message-ID: <381544.rc1957189153@nixpkgs.nixlore.dev>
In-Reply-To: <381544.patch.96c93afd6127@nixpkgs.nixlore.dev>
References: <381544@nixpkgs.nixlore.dev> <381544.patch.96c93afd6127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381544#discussion_r1957189153
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpls/package.nix b/pkgs/by-name/mp/mpls/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/mhersson/mpls/cmd.Version=${version}"
> +    "-X github.com/mhersson/mpls/internal/mpls.Version=${version}"
> +  ];
> +

```suggestion

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
