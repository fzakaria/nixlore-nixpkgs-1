From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [plyfile] fix build
Date: Fri, 10 Nov 2023 23:24:20 +0000
Message-ID: <266695.rc1390015786@nixpkgs.nixlore.dev>
In-Reply-To: <266695.patch.b731c385b04c@nixpkgs.nixlore.dev>
References: <266695@nixpkgs.nixlore.dev> <266695.patch.b731c385b04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266695#discussion_r1390015786
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyfile/default.nix b/pkgs/development/python-modules/plyfile/default.nix
> @@ -11,6 +11,8 @@ buildPythonPackage rec {
>    };
>  
>    propagatedBuildInputs = [ numpy ];
> +  buildInputs = [ pdm-pep517 ];

probably doesn't make a massive difference, but I think nativeBuildInputs would be more appropriate.
```suggestion
  nativeBuildInputs = [ pdm-pep517 ];
```
