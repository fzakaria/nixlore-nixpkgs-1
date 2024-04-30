From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Tue, 30 Apr 2024 21:37:51 +0000
Message-ID: <307838.rc1585551365@nixpkgs.nixlore.dev>
In-Reply-To: <307838.patch.b4fbf5f8277e@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev> <307838.patch.b4fbf5f8277e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#discussion_r1585551365
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt-2-simple/default.nix b/pkgs/development/python-modules/gpt-2-simple/default.nix
> @@ -15,8 +15,6 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ regex requests tqdm numpy toposort tensorflow ];
>  
> -  dontCheck = true; # no tests in upstream

this breaks the build (tested x86_64-linux)

please:
```suggestion

  doCheck = false; # no tests in upstream
```
