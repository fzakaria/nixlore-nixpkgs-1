From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.sentence-transformers
Date: Tue, 07 Jan 2025 17:35:41 +0000
Message-ID: <371864.c2575870784@nixpkgs.nixlore.dev>
In-Reply-To: <371864@nixpkgs.nixlore.dev>
References: <371864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371864#issuecomment-2575870784
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is caused by a missing `pythonPackages312.pillow` dependency. I was able to fix it with the following overlay:

```nix
(final: prev: {
  python312 = prev.python312.override {
    packageOverrides = finalPy: prevPy: {
      sentence-transformers = prevPy.sentence-transformers.overridePythonAttrs (old: {
        dependencies = old.dependencies ++ [ finalPy.pillow ];
      });
    };
  };
})
```
