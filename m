From: "martiege" <martiege@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clamav
Date: Fri, 16 Aug 2024 09:25:36 +0000
Message-ID: <334852.c2293160043@nixpkgs.nixlore.dev>
In-Reply-To: <334852@nixpkgs.nixlore.dev>
References: <334852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334852#issuecomment-2293160043
X-GitHub-Login: martiege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading to version 1.4.0 works:
```
(final: prev: {
  clamav = prev.clamav.overrideAttrs (old: rec {
    version = "1.4.0";
    src = pkgs.fetchurl {
      url = "https://www.clamav.net/downloads/production/${old.pname}-${version}.tar.gz";
      hash = "sha256-1nqymeXKBdrT2imaXqc9YCCTcqW+zX8TuaM8KQM4pOY=";
    };
  });
})
```
