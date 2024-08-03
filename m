From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytask: init at 0.5.1
Date: Sat, 03 Aug 2024 17:29:49 +0000
Message-ID: <321304.rc1702850922@nixpkgs.nixlore.dev>
In-Reply-To: <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
References: <321304@nixpkgs.nixlore.dev> <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321304#discussion_r1702850922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  # The test suite runs the installed command for e2e tests
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin";
> +  '';
> +
> +  disabledTests = [
> +    # This accesses the network
> +    "test_download_file"

```suggestion
    "test_download_file"
    # racy
    "test_more_nested_pytree_and_python_node_as_return_with_names"
```
see ofborg logs
