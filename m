From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 12 Nov 2023 00:13:22 +0000
Message-ID: <265375.rc1390304900@nixpkgs.nixlore.dev>
In-Reply-To: <265375.patch.9d98aa3a9b4a@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.patch.9d98aa3a9b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1390304900
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1471,6 +1475,9 @@ with python311Packages;
>  buildPythonPackage rec {
>    name = "mypackage";
>    src = ./path/to/package/source;
> +  venvDir = "./.venv"; # used as the editable install destination
> +  buildInputs = [ editableInstallHook ];

I may be wrong, but
```suggestion
  nativeBuildInputs = [ editableInstallHook ];
```
