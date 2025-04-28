From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Mon, 28 Apr 2025 17:45:51 +0000
Message-ID: <401730.rc2064177618@nixpkgs.nixlore.dev>
In-Reply-To: <401730.patch.2b0fb592f10e@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.patch.2b0fb592f10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2064177618
X-GitHub-Login: bengsparks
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

`command = "rosversion"` does not output a version. See for yourself
```
$ nix-build -A python3Packages.rospkg.passthru.tests.version   
```

Try something similar to what was done [here](https://github.com/NixOS/nixpkgs/blob/3ddd6321afb8db7f1fbbc2d6321c303c2659a4b7/pkgs/development/python-modules/wgpu-py/default.nix#L111).
