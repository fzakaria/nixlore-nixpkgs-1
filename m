From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openstep-parser: init at 2.0.1
Date: Wed, 21 Aug 2024 00:47:28 +0000
Message-ID: <335100.rc1724141683@nixpkgs.nixlore.dev>
In-Reply-To: <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
References: <335100@nixpkgs.nixlore.dev> <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335100#discussion_r1724141683
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstep-parser/default.nix b/pkgs/development/python-modules/openstep-parser/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "OpenStep plist reader/writer for Python";
> +    homepage = "https://github.com/kronenthaler/openstep-parser";
> +    changelog = "https://github.com/kronenthaler/openstep-parser/releases/tag/${version}";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ ilaumjd ];
> +  };

```suggestion
  meta = {
    description = "OpenStep plist reader/writer for Python";
    homepage = "https://github.com/kronenthaler/openstep-parser";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ ilaumjd ];
  };
```
`meta = with lib; ...` is an anti-pattern, as is including the version in the changelog. However, openstep-parser doesn't actually have any releases, so `https://github.com/kronenthaler/openstep-parser/releases` would be meaningless. I recommend you omit the changelog field.
