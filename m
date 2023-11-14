From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizincide: 2.5.5 -> 2.7.6
Date: Tue, 14 Nov 2023 18:54:54 +0000
Message-ID: <265073.rc1393103365@nixpkgs.nixlore.dev>
In-Reply-To: <265073.patch.2bec093c4683@nixpkgs.nixlore.dev>
References: <265073@nixpkgs.nixlore.dev> <265073.patch.2bec093c4683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265073#discussion_r1393103365
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.7.6";
>  
>    src = fetchFromGitHub {
>      owner = "MiniZinc";
>      repo = "MiniZincIDE";
>      rev = version;
> -    sha256 = "sha256-0U3KFRDam8psbCaEOcrwqzICAy1oBgo8SFEiR/PMqZk=";
> +    sha256 = "sha256-NUGQmOkdnEZq+wr/VhjSR/IBwF565U4QlTkmpjOYJes=";

Applied against master and building, I get this error (after enabling NIXPKGS_ALLOW_INSECURE due to QtWebKit):

```
source> removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/fv24ifwcsw9cc3gawr4wfzanlhbi8v7f-source.drv':
         specified: sha256-NUGQmOkdnEZq+wr/VhjSR/IBwF565U4QlTkmpjOYJes=
            got:    sha256-Fwt4zuIKwurCx0EriwSOea4zAJ7Bmr8Stt0dQ8Ux0cs=
error: 1 dependencies of derivation '/nix/store/z1wqw3gy3d6cfqs80lzv0pjqsdw8njqz-minizinc-ide-2.7.6.drv' failed to build
```
