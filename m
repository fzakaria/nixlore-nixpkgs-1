From: "ldesousa" <ldesousa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGis fails to start with an exception
Date: Tue, 17 Sep 2024 08:09:15 +0000
Message-ID: <341351.c2354835352@nixpkgs.nixlore.dev>
In-Reply-To: <341351@nixpkgs.nixlore.dev>
References: <341351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341351#issuecomment-2354835352
X-GitHub-Login: ldesousa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the following set-up from geospatial-nix:

```
  geopkgs = inputs.geonix.packages.${pkgs.system};

in {
  packages = [
    geopkgs.gdal-minimal
  ];

  applications.qgis = {
    enable = true;
    package = geopkgs.qgis;
    withGrass = false;
    pythonPackages = p: [  ];
    plugins = p: [  ];
  };

  nixgl.enable = true;

}
```

When I start the shell some kind of massive compilation starts, it goes on for several hours until it exhausts RAM and crashes. I have 16 GB on chip plus 8 GB in swap.

Is there any alternative?
