From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: use pytest-benchmark to disable benchmarks
Date: Thu, 14 Mar 2024 13:30:19 +0000
Message-ID: <295857.rc1524884567@nixpkgs.nixlore.dev>
In-Reply-To: <295857.rc1524848726@nixpkgs.nixlore.dev>
References: <295857@nixpkgs.nixlore.dev> <295857.rc1524848726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295857#discussion_r1524884567
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -234,18 +234,19 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>    nativeInstallCheckInputs = with python3.pkgs; [
>      pytestCheckHook
> +    pytest-benchmark

OK, I see, building without `pytest-benchmark` is causing

```
Executing pytestCheckPhase
/build/source/build/autotest /build/source/build
Copying /nix/store/kvpxdc0027xzkfwyi145r8v139wj24mf-proj-9.4.0/share/proj/proj.db to /build/source/build/autotest/gcore/tmp/proj_db_tmpdir
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --benchmark-disable
  inifile: /build/source/build/autotest/pytest.ini
  rootdir: /build/source/build/autotest
``` 

But I would still prefer something less counter-intuitive.
