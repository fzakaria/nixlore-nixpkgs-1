From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: fix sip and pyqt5-sip compatibility
Date: Mon, 18 Dec 2023 17:30:35 +0000
Message-ID: <274408.c1861136330@nixpkgs.nixlore.dev>
In-Reply-To: <274408@nixpkgs.nixlore.dev>
References: <274408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274408#issuecomment-1861136330
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QGIS tested, the output looks OK. Application is not crashing anymore.

* should succeed
```
QgsRuleBasedRenderer.Rule(QgsSymbol.defaultSymbol(QgsWkbTypes.LineGeometry))
<qgis._core.QgsRuleBasedRenderer.Rule object at 0x7fa8c2d257e0>
```
* should fail
```
QgsRuleBasedRenderer.Rule(QgsSymbol.defaultSymbol(QgsWkbTypes.LineGeometry), None, label="")
Traceback (most recent call last):
  File "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/code.py", line 90, in runcode
    exec(code, self.locals)
  File "<input>", line 1, in <module>
TypeError: Rule(): argument 2 has unexpected type 'NoneType'
```
@NixOS/geospatial , this PR is now ready to be reviewed. Great thanks for fix belongs to @dvdkon
