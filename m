From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.python312Packages.psycopg
Date: Wed, 18 Dec 2024 02:51:03 +0000
Message-ID: <366014.c2550195713@nixpkgs.nixlore.dev>
In-Reply-To: <366014@nixpkgs.nixlore.dev>
References: <366014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366014#issuecomment-2550195713
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is a packaging issue, more with your machine being under to much load or an upstream issue.

Machine is relatively modern and not under load, but it could be due to running in QEMU due to cross-compiling.

I couldn't figure out how to skip the tests. Maybe something similar to this would work?

```
pkgs.paperless-ngx.override (paperless-ngx-old-attrs: {
  python3 = paperless-ngx-old-attrs.python3.override {
     packageOverrides = self: pypkgs-old: {
      psycopg = pypkgs-old.psycopg.overridePythonAttrs {
        pytestCheckPhase = ''true'';
        doCheck = false;
      };
    };
  };
});
```
