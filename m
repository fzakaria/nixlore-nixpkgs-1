From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyamlboot.tests: fix the eval
Date: Fri, 01 Nov 2024 15:02:15 +0000
Message-ID: <352825.rc1825925803@nixpkgs.nixlore.dev>
In-Reply-To: <352825.patch.1301e4f0b024@nixpkgs.nixlore.dev>
References: <352825@nixpkgs.nixlore.dev> <352825.patch.1301e4f0b024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352825#discussion_r1825925803
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyamlboot/package.nix b/pkgs/by-name/py/pyamlboot/package.nix
> @@ -27,9 +28,9 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    passthru.tests.version = testers.testVersion {
> -    package = "pyamlboot";
> +    package = pyamlboot;
>      command = "boot.py -v";
> -    version = "boot.py ${version}";
> +    version = "boot.py 1.0";

```suggestion
    version = "boot.py ${lib.versions.majorMinor version}";
```
?
