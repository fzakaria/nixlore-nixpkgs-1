From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Sun, 03 Dec 2023 15:23:50 +0000
Message-ID: <269358.rc1413132864@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1411930004@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1411930004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1413132864
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, rpyc
> +, scipy
> +, callPackage
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "linien-common";
> +  version = "0.8.0";

Having these issues when upgrading. Any ideas how to fix?
```
error: builder for '/nix/store/iwy00m1s4lcmc31y16wb49gakn0h6xaz-python3.11-linien-common-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >     USER_DATA_PATH.mkdir(parents=True, exist_ok=True)
       >   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/pathlib.py", line 1120, in mkdir
       >     self.parent.mkdir(parents=True, exist_ok=True)
       >   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/pathlib.py", line 1120, in mkdir
       >     self.parent.mkdir(parents=True, exist_ok=True)
       >   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/pathlib.py", line 1120, in mkdir
       >     self.parent.mkdir(parents=True, exist_ok=True)
       >   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/pathlib.py", line 1116, in mkdir
       >     os.mkdir(self, mode)
       > PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
       For full logs, run 'nix log /nix/store/iwy00m1s4lcmc31y16wb49gakn0h6xaz-python3.11-linien-common-1.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/x151s9x772gj4rswwbfbswm1v950f444-python3.11-linien-client-1.0.0.drv' failed to build
```
