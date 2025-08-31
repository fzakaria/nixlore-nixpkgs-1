From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] procfd: init at 1.1.0
Date: Sun, 31 Aug 2025 14:02:41 +0000
Message-ID: <423769.rc2312475234@nixpkgs.nixlore.dev>
In-Reply-To: <423769.patch.2d3594f389f9@nixpkgs.nixlore.dev>
References: <423769@nixpkgs.nixlore.dev> <423769.patch.2d3594f389f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423769#discussion_r2312475234
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/procfd/package.nix b/pkgs/by-name/pr/procfd/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "deshaw";
> +    repo = "procfd";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-M2VFy7WqvoxgzEpS0qd7nGLRt2pKGZlfU9uUHlwDC7Y=";
> +  };
> +
> +  cargoHash = "sha256-YmUzcJ8SM3iwjeDZXWBrDcT793ZyF6QdwxuYDh69xZw=";
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
Can you try adding this please?
