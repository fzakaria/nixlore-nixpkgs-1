From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ziti: init at v1.5.4
Date: Sun, 16 Nov 2025 01:38:41 +0000
Message-ID: <425154.rc2530833944@nixpkgs.nixlore.dev>
In-Reply-To: <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
References: <425154@nixpkgs.nixlore.dev> <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425154#discussion_r2530833944
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti/package.nix b/pkgs/by-name/zi/ziti/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/openziti/ziti/common/version.Version=v${finalAttrs.version}"
> +    "-X github.com/openziti/ziti/common/version.Revision=v${finalAttrs.version}"
> +  ];
> +

I think we can add `versionCheckHook` to test if the binary is running fine:

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "version";
```

What do you think?
