From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.8.1 -> 1.8.8
Date: Fri, 16 Feb 2024 19:07:39 +0000
Message-ID: <264104.rc1492884352@nixpkgs.nixlore.dev>
In-Reply-To: <264104.patch.31deaa7d3d47@nixpkgs.nixlore.dev>
References: <264104@nixpkgs.nixlore.dev> <264104.patch.31deaa7d3d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264104#discussion_r1492884352
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -9,18 +9,19 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-XbihTQJtoiRRfwjMCP+XEPmbt7//zFPx1fIWOvn92Nc=";
> +    sha256 = "sha256-ZiEFiVP6C0LqXQy3EF+obLhxorvcpOCo2c9E+W9YnHs=";
>    };
>  
> -  nativeCheckInputs = with python3Packages; [ flexmock pytestCheckHook pytest-cov ];
> +  nativeCheckInputs = with python3Packages; [ apprise flexmock pytestCheckHook pytest-cov ];

This is more declarative, but feel free to ignore this if you disagree.

```suggestion
  nativeCheckInputs = with python3Packages; [ flexmock pytestCheckHook pytest-cov ] ++ passthru.optional-dependencies.apprise;
```
