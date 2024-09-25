From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geos: 3.12.2 -> 3.13.0
Date: Wed, 25 Sep 2024 09:52:54 +0000
Message-ID: <344310.c2373612027@nixpkgs.nixlore.dev>
In-Reply-To: <344310@nixpkgs.nixlore.dev>
References: <344310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344310#issuecomment-2373612027
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, do you know why django depends on geos and gdal and if we can prevent this? This makes geos impact more packages that it needs to (for instance authentik has nothing to do with GIS).

```
nix why-depends --derivation .#python311Packages.django-bootstrap4 .#geos

/nix/store/qsh8mm45wdrq65dnhhcych7r7c5rnz1s-python3.11-django-bootstrap4-24.3.drv
└───/nix/store/f2kpjf0npib1917pcnpk4nj12l6gw67s-python3.11-django-4.2.16.drv
    └───/nix/store/gjpp02j3yk8cxl32i5j6fjz3ygizr5nk-django_4_set_geos_gdal_lib.patch.drv
        └───/nix/store/pys27lk906fx6ivczv5swrxpdvqq6w2n-geos-3.13.0.drv
```
