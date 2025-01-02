From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 21:32:27 +0000
Message-ID: <370103.rc1901278703@nixpkgs.nixlore.dev>
In-Reply-To: <370103.patch.34ba1df71353@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev> <370103.patch.34ba1df71353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#discussion_r1901278703
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -65,14 +66,23 @@ buildPythonPackage rec {
> [...]
> -  ];
> +      # Requirements for tests are not quite ready
> +      "test_register_language"
> +      "test_language_binary_missing"
> +
> +      # https://github.com/Textualize/textual/issues/5449
> +      "test_setting_unknown_language"
> +      "test_update_highlight_query"

I think we can add more details here:

```suggestion
      # Requires python bindings for tree-sitter languages
      # https://github.com/Textualize/textual/issues/5449
      "test_setting_unknown_language"
      "test_update_highlight_query"
```
