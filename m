From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdsf: init at 0.5.1
Date: Fri, 21 Feb 2025 15:04:46 +0000
Message-ID: <383954.rc1965641951@nixpkgs.nixlore.dev>
In-Reply-To: <383954.patch.7664ad131279@nixpkgs.nixlore.dev>
References: <383954@nixpkgs.nixlore.dev> <383954.patch.7664ad131279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383954#discussion_r1965641951
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdsf/package.nix b/pkgs/by-name/md/mdsf/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  checkFlags = [
> +    "--skip=tests::it_should_add_go_package_if_missing"
> +    "--skip=tests::it_should_format_the_code"
> +    "--skip=tests::it_should_format_the_codeblocks_that_start_with_whitespace"
> +    "--skip=tests::it_should_not_care_if_go_package_is_set"
> +    "--skip=tests::it_should_not_modify_outside_blocks"
> +  ];
> +

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };
```
