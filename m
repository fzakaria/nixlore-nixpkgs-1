From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion: 0.0.9 -> 0.0.12
Date: Mon, 22 Apr 2024 11:41:25 +0000
Message-ID: <305055.rc1574613475@nixpkgs.nixlore.dev>
In-Reply-To: <305055.rc1574233192@nixpkgs.nixlore.dev>
References: <305055@nixpkgs.nixlore.dev> <305055.rc1574233192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305055#discussion_r1574613475
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -17,6 +17,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    propagatedBuildInputs = with python3.pkgs; [
>      pyqt5
> +    pyqt6

yeah seems like its dependent on both, removing qt5 yields the following error

```
error: builder for '/nix/store/1zqwzwgyihajzqad8m50kawmd5zd2m2y-lenovo-legion-app-0.0.12.drv' failed with exit code 1;
       last 10 log lines:
       >
       >         ********************************************************************************
       >         Requirements should be satisfied by a PEP 517 installer.
       >         If you are using pip, you can try `pip install --use-pep517`.
       >         ********************************************************************************
       >
       > !!
       >   ir_d = dist.fetch_build_eggs(dist.install_requires)
       > /nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11: No module named pip
       > error: Command '['/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--
no-deps', '-w', '/build/tmpkbr2av9s', '--quiet', 'PyQT5']' returned non-zero exit status 1.
       For full logs, run 'nix log /nix/store/1zqwzwgyihajzqad8m50kawmd5zd2m2y-lenovo-legion-app-0.0.12.drv'.
```
