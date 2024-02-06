From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pg=5Ftileserv:_1.0.10_=E2=86=92_1.0.11?=
Date: Tue, 06 Feb 2024 09:01:16 +0000
Message-ID: <285856.r1864604453@nixpkgs.nixlore.dev>
In-Reply-To: <285856@nixpkgs.nixlore.dev>
References: <285856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285856#pullrequestreview-1864604453
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes looks good.

Manually tested:

```
export DATABASE_URL=postgresql://localhost/imincik

./result/bin/pg_tileserv
INFO[0000] pg_tileserv 1.0.11
INFO[0000] Run with --help parameter for commandline options
INFO[0000] Using database connection info from environment variable DATABASE_URL
INFO[0000] Serving HTTP  at http://0.0.0.0:7800/
INFO[0000] Serving HTTPS at http://0.0.0.0:7801/
INFO[0000] Using CoordinateSystem.SRID 3857 with bounds [-2.00375083427892e+07, -2.00375083427892e+07, 2.00375083427892e+07, 2.00375083427892e+07]
INFO[0000] Connected as 'imincik' to 'imincik' @ 'localhost'
INFO[0000] Serving HTTP  at 0.0.0.0:7800
```

```
curl http://localhost:7800/health

200 OK
```

Reviewed-by: imincik <imincik@users.noreply.github.com>
