From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-iam-policy-validator: init at 0.0.9
Date: Fri, 04 Jul 2025 08:29:54 +0000
Message-ID: <421547.rc2184729498@nixpkgs.nixlore.dev>
In-Reply-To: <421547.patch.7ea663a055c9@nixpkgs.nixlore.dev>
References: <421547@nixpkgs.nixlore.dev> <421547.patch.7ea663a055c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421547#discussion_r2184729498
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-iam-policy-validator/package.nix b/pkgs/by-name/te/terraform-iam-policy-validator/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
> +
> +  # Some tests require network
> +  disabledTestPaths = [ "test/test_accessAnalyzer.py" ];
> +
> +  # Tests need to be run relative to a subdir
> +  preCheck = "pushd iam_check";
> +  postCheck = "popd";

```suggestion
  preCheck = ''
    pushd iam_check
  '';
  postCheck = ''
    popd
  '';
```
