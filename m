From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Tue, 20 Aug 2024 11:52:35 +0000
Message-ID: <335545.rc1723181629@nixpkgs.nixlore.dev>
In-Reply-To: <335545.patch.d1d8d02beace@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev> <335545.patch.d1d8d02beace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#discussion_r1723181629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +    # working directory to be at the root of the project's source code
> +    cd ${src}
> +    ${python3Packages.python}/bin/python main.py
> +
> +    EOF
> +    chmod +x $out/bin/streamcontroller
> +
> +    wrapProgram $out/bin/streamcontroller --prefix PYTHONPATH : "$PYTHONPATH"

We can do this in one go

```suggestion
    makeWrapper ${python3.interpreter} $out/bin/streamcontroller \
      --add-args $out/share/streamcontroller/main.py \
      --prefix PYTHONPATH : "$PYTHONPATH"
```
or similar
