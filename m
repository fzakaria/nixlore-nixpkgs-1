From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: init at 3.38.0
Date: Wed, 16 Oct 2024 08:16:59 +0000
Message-ID: <348717.rc1802588219@nixpkgs.nixlore.dev>
In-Reply-To: <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
References: <348717@nixpkgs.nixlore.dev> <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348717#discussion_r1802588219
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    installShellCompletion --cmd alist \
> +      --bash <($out/bin/alist completion bash) \
> +      --fish <($out/bin/alist completion fish) \
> +      --zsh <($out/bin/alist completion zsh)
> +  '';
> +
> +  passthru.tests = {
> +    version = testers.testVersion {

[`versionCheckHook`][1] is [preferred][2] over `testers.testVersion`.  Besides reasons mentioned in the doc, `testers.testVersion` cannot handle `overrideAttrs` here because `buildGoModule` does not support the `finalAttrs` pattern yet.

```nix
  doInstallCheck = true;
  versionCheckProgramArg = "version";
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
```

[1]: https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
[2]: https://nixos.org/manual/nixpkgs/unstable/#var-passthru-tests-packages
