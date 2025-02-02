From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docling: init at 2.17.0
Date: Sun, 02 Feb 2025 01:47:07 +0000
Message-ID: <359783.c2629197266@nixpkgs.nixlore.dev>
In-Reply-To: <359783@nixpkgs.nixlore.dev>
References: <359783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359783#issuecomment-2629197266
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to review this with some more attention, but the first thing that pops into my view is that `docling` here is defined as (just) an application, while it should be both a module to import and an application. You can put.

```
docling = toPythonModule (pkgs.docling.override {
    python3 = python;
  });
```

into `pkgs/top-level/python-packages.nix` to make it work as both, I think.
