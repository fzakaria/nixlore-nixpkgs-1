From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 09:54:35 +0000
Message-ID: <394552.rc2020112952@nixpkgs.nixlore.dev>
In-Reply-To: <394552.patch.899c6a51e2db@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.patch.899c6a51e2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020112952
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  postPatch = ''
> +    # Replace OTB_ROOT with the actual path from nix build (so one doesn't have to set it during runtime)
> +    substituteInPlace pyotb/helpers.py --replace-fail 'OTB_ROOT = os.environ.get("OTB_ROOT")' 'OTB_ROOT = "${otb}"'
> +
> +    # Remove setting these path as we have build OTB from source and these are statically linked, no need to set these environment
> +    substituteInPlace pyotb/helpers.py --replace-fail 'os.environ["GDAL_DATA"] = gdal_data' ""
> +    substituteInPlace pyotb/helpers.py --replace-fail 'os.environ["PROJ_LIB"] = proj_lib' ""
> +    substituteInPlace pyotb/helpers.py --replace-fail 'os.environ["GDAL_DRIVER_PATH"] = "disable"' ""

```suggestion
    substituteInPlace pyotb/helpers.py \
      --replace-fail 'os.environ["GDAL_DATA"] = gdal_data' "" \
      --replace-fail 'os.environ["PROJ_LIB"] = proj_lib' "" \
      --replace-fail 'os.environ["GDAL_DRIVER_PATH"] = "disable"' ""
```
