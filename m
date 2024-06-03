From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.4.0 -> 9.4.1
Date: Mon, 03 Jun 2024 11:10:39 +0000
Message-ID: <316828.c2144923272@nixpkgs.nixlore.dev>
In-Reply-To: <316828@nixpkgs.nixlore.dev>
References: <316828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316828#issuecomment-2144923272
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyproj error:

```
=================================== FAILURES ===================================                                                                                                                                                              │
│____________________________ test_datum__from_epsg _____________________________                                                                                                                                                              │
│                                                                                                                                                                                                                                              │
│    def test_datum__from_epsg():                                                                                                                                                                                                              │
│        datum_wkt = (                                                                                                                                                                                                                         │
│            'ENSEMBLE["World Geodetic System 1984 ensemble",'                                                                                                                                                                                 │
│            'MEMBER["World Geodetic System 1984 (Transit)",ID["EPSG",1166]],'                                                                                                                                                                 │
│            'MEMBER["World Geodetic System 1984 (G730)",ID["EPSG",1152]],'                                                                                                                                                                    │
│            'MEMBER["World Geodetic System 1984 (G873)",ID["EPSG",1153]],'                                                                                                                                                                    │
│            'MEMBER["World Geodetic System 1984 (G1150)",ID["EPSG",1154]],'                                                                                                                                                                   │
│            'MEMBER["World Geodetic System 1984 (G1674)",ID["EPSG",1155]],'                                                                                                                                                                   │
│            'MEMBER["World Geodetic System 1984 (G1762)",ID["EPSG",1156]],'                                                                                                                                                                   │
│            'MEMBER["World Geodetic System 1984 (G2139)",ID["EPSG",1309]],'                                                                                                                                                                   │
│            'ELLIPSOID["WGS 84",6378137,298.257223563,LENGTHUNIT["metre",1],'                                                                                                                                                                 │
│            'ID["EPSG",7030]],ENSEMBLEACCURACY[2.0],ID["EPSG",6326]]'                                                                                                                                                                         │
│        )                                                                                                                                                                                                                                     │
│>       assert Datum.from_epsg("6326").to_wkt() == datum_wkt                                                                                                                                                                                  │
│E       assert 'ENSEMBLE["Wo..."EPSG",6326]]' == 'ENSEMBLE["Wo..."EPSG",6326]]'                                                                                                                                                               │
│E                                                                                                                                                                                                                                             │
│E         Skipping 464 identical leading characters in diff, use -v to show                                                                                                                                                                   │
│E         - G",1309]],ELLIPSOID["WGS 84",6378137,298.257223563,LENGTHUNIT["metre",1],ID["EPSG",7030]],ENSEMBLEACCURACY[2.0],ID["EPSG",6326]]                                                                                                  │
│E         + G",1309]],MEMBER["World Geodetic System 1984 (G2296)",ID["EPSG",1383]],ELLIPSOID["WGS 84",6378137,298.257223563,LENGTHUNIT["metre",1],ID["EPSG",7030]],ENSEMBLEACCURACY[2.0],ID["EPSG",6326]]                                     │
│E         ?        +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++                                                                                                                                                              │
│                                                                                                                                                                                                                                              │
```

I think this failure is caused by [update of EPSG DB](https://github.com/OSGeo/PROJ/pull/4086) which has happen in this version.
