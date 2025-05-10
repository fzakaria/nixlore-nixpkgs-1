From: "magthe" <magthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `haskellPackages.postgresql-libpq-configure`
Date: Sat, 10 May 2025 04:27:43 +0000
Message-ID: <370138.c2868339091@nixpkgs.nixlore.dev>
In-Reply-To: <370138@nixpkgs.nixlore.dev>
References: <370138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370138#issuecomment-2868339091
X-GitHub-Login: magthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those of us who aren't using master I've gotten it to build by making an overlay that ensures both `pkg-config` and `postgresql` is available at build time:

```
postgresql-libpq-configure = (hl.dontCheck
  (oldpkgs.callHackageDirect {
    pkg = "postgresql-libpq-configure";
    ver = "0.10.0.1";
    sha256 =
      "sha256-gjkUAX4XVMFcNOqtltzM1HsevgtRg4x4Hd/mVq4ZOp8=";
  } { })).overrideAttrs (finalAttrs: prevAttrs: {
    nativeBuildInputs = prevAttrs.nativeBuildInputs
      ++ [ prev.pkg-config prev.postgresql ];
  });
```
