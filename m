From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream: init at 2.4.1
Date: Fri, 28 Mar 2025 21:32:37 +0000
Message-ID: <383451.rc2019429303@nixpkgs.nixlore.dev>
In-Reply-To: <383451.patch.795f16021c13@nixpkgs.nixlore.dev>
References: <383451@nixpkgs.nixlore.dev> <383451.patch.795f16021c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383451#discussion_r2019429303
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    lzip
> +    patch
> +  ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    bubblewrap
> +  ];
> +

```suggestion

  pythonImportsCheck = [ "buildstream" ];
  
  nativeCheckInputs = [
    pytestCheckHook
    versionCheckHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/bst";
  versionCheckProgramArg = "--version";

```
