From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Tue, 29 Apr 2025 06:50:49 +0000
Message-ID: <401730.rc2065630607@nixpkgs.nixlore.dev>
In-Reply-To: <401730.rc2064177618@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.rc2064177618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2065630607
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  doCheck = true;
> +
> +  pythonImportCheck = [ "rospkg" ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = pname;
> +    command = "rosversion";

This doesn't work:
```sh

this derivation will be built:
  /nix/store/zvhwziv0xivg47qnjjffyv3lpj7axgj3-python3.12-rospkg-1.6.0-test-version.drv
building '/nix/store/zvhwziv0xivg47qnjjffyv3lpj7axgj3-python3.12-rospkg-1.6.0-test-version.drv'...
rosversion rospkg returned a non-zero exit code.
Cannot locate [rospkg]
error: builder for '/nix/store/zvhwziv0xivg47qnjjffyv3lpj7axgj3-python3.12-rospkg-1.6.0-test-version.drv' failed with exit code 1;
       last 2 log lines:
       > rosversion rospkg returned a non-zero exit code.
       > Cannot locate [rospkg]
       For full logs, run:
         nix log /nix/store/zvhwziv0xivg47qnjjffyv3lpj7axgj3-python3.12-rospkg-1.6.0-test-version.drv
```
