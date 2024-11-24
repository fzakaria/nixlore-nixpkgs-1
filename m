From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove overuse of with lib in pythonPackages.textblob
Date: Sun, 24 Nov 2024 11:35:32 +0000
Message-ID: <358680.rc1855427934@nixpkgs.nixlore.dev>
In-Reply-To: <358680.patch.36c432e92d7f@nixpkgs.nixlore.dev>
References: <358680@nixpkgs.nixlore.dev> <358680.patch.36c432e92d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358680#discussion_r1855427934
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
> @@ -21,15 +21,15 @@ buildPythonPackage rec {
>  
>    dependencies = [ nltk ];
>  
> -  doCheck = true;
> +  nativeCheckInputs = [ pytestCheckHook ];

You need to add this to the inputs at the start
