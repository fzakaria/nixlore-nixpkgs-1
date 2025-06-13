From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.typedload: init at 2.37
Date: Fri, 13 Jun 2025 17:52:53 +0000
Message-ID: <405037.rc2145687327@nixpkgs.nixlore.dev>
In-Reply-To: <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev> <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037#discussion_r2145687327
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pythonImportsCheck = [ "typedload" ];
> +
> +  meta = with lib; {
> +    homepage = "https://ltworf.github.io/typedload/";
> +    description = "Load and dump json-like data into typed data structures";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ppentchev ];
> +  };

Please avoid `with lib;`, and let's add `changelog`, too.

```suggestion
  meta = {
    homepage = "https://ltworf.github.io/typedload/";
    changelog = "https://ltworf.codeberg.page/typedload/CHANGELOG.html";
    description = "Load and dump json-like data into typed data structures";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ ppentchev ];
  };
```
