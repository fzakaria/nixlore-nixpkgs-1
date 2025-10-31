From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rolesum: init at 1.5.6
Date: Fri, 31 Oct 2025 13:25:55 +0000
Message-ID: <409710.rc2481414666@nixpkgs.nixlore.dev>
In-Reply-To: <409710.patch.3a6c15cae3b6@nixpkgs.nixlore.dev>
References: <409710@nixpkgs.nixlore.dev> <409710.patch.3a6c15cae3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409710#discussion_r2481414666
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rolesum/package.nix b/pkgs/by-name/ku/kubectl-rolesum/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ldflags = [
> +    "-X github.com/Ladicle/kubectl-rolesum/cmd.version=${finalAttrs.version}"
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

```suggestion
  versionCheckProgramArg = [ "--version" ];
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```

`doInstallCheck = true;` is also required

https://github.com/NixOS/nixpkgs/blob/76a7013f4631d857e5f576896ab86ebc9cca3579/doc/hooks/udevCheckHook.section.md?plain=1#L7
