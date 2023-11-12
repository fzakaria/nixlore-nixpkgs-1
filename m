From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 12 Nov 2023 00:50:19 +0000
Message-ID: <265375.rc1390310665@nixpkgs.nixlore.dev>
In-Reply-To: <265375.rc1390304466@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.rc1390304466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1390310665
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1471,6 +1475,9 @@ with python311Packages;
>  buildPythonPackage rec {
>    name = "mypackage";
>    src = ./path/to/package/source;
> +  venvDir = "./.venv"; # used as the editable install destination

I don't get this value in the nixlang anywhere. It just gets transformed into an environment variable using the normal derivation mechanism.

If the path doesn't exist then the instantiation will fail with a read error. Unfortunately I don't think there's any way to mitigate this error, unless you can tell me where to put the check. It can't be in the shell script since we'll fail before that gets a chance to run if it doesn't exist.
