From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Sat, 20 Jul 2024 16:07:03 +0000
Message-ID: <326978.rc1685481783@nixpkgs.nixlore.dev>
In-Reply-To: <326978.rc1684107318@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev> <326978.rc1684107318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1685481783
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpylist2/default.nix b/pkgs/development/python-modules/bpylist2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  patches = [ ./pylint-fix.patch ];
> +
> +  pythonImportsCheck = [ "bpylist2" ];
> +  nativeCheckInputs = [
> +    pytest-pylint
> +    pytest-pycodestyle

Not providing them would cause the following build failure:
```
       > Running phase: installCheckPhase
       > ERROR: usage: pytest [options] [file_or_dir] [file_or_dir] [...]
       > pytest: error: unrecognized arguments: --pycodestyle --pylint --pylint-rcfile=pylint.rc
       >   inifile: /build/source/setup.cfg
       >   rootdir: /build/source
       > 
```
