From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.proxy-py: fix hash
Date: Tue, 29 Oct 2024 11:42:28 +0000
Message-ID: <352087.c2443980575@nixpkgs.nixlore.dev>
In-Reply-To: <352087@nixpkgs.nixlore.dev>
References: <352087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352087#issuecomment-2443980575
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary overlay for those who need it now:

```nix
(final: prev: {
  python312 = prev.python312.override {
    packageOverrides = final: prevPy: {

      # Temporary fix for python312Packages.proxy-py (hash mismatch)
      proxy-py = prevPy.proxy-py.overridePythonAttrs (oldAttrs: {
        src = prev.pkgs.fetchFromGitHub {
          owner = "abhinavsingh";
          repo = "proxy.py";
          rev = "refs/tags/v${oldAttrs.version}";
          hash = "sha256-icFYpuPF76imPxsRcbqvC03pHdGga2GUwvKqbeWg3+E=";
        };
      });

    };
  };
  python312Packages = final.python312.pkgs;
})
```
