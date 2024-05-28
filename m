From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf2: fix
Date: Tue, 28 May 2024 16:58:57 +0000
Message-ID: <314743.rc1617631829@nixpkgs.nixlore.dev>
In-Reply-To: <314743.rc1615155479@nixpkgs.nixlore.dev>
References: <314743@nixpkgs.nixlore.dev> <314743.rc1615155479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314743#discussion_r1617631829
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdf2/default.nix b/pkgs/development/python-modules/pypdf2/default.nix
> @@ -22,9 +21,10 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ flit-core ];
>  
> -  propagatedBuildInputs = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
> +  dependencies = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
>  
> -  nativeCheckInputs = [ unittestCheckHook ];
> +  # no test

@SuperSandro2000 
I believe we don’t need these tests anymore. Running `pytest` (if configured to ignore the deprecation warnings) on patched 3.0.0 resulted in 184 errors, over 160 related to network issue, with the rest being `FileNotFound`.

Considering that `PyPDF2` has already been marked as deprecated upstream and is not actively maintained, we don't need to spend much effort on this.
