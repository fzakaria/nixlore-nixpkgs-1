From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qrcode: 8.0 -> 8.2
Date: Fri, 09 May 2025 18:47:42 +0000
Message-ID: <403126.r2829396940@nixpkgs.nixlore.dev>
In-Reply-To: <403126@nixpkgs.nixlore.dev>
References: <403126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403126#pullrequestreview-2829396940
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff lgtm, and is the same as https://nixpkgs-update-logs.nix-community.org/python3Packages.qrcode/2025-05-06.log

Not sure why we fetch from PyPI though: this package also work for me with:
```nix
  src = fetchFromGitHub {
    owner = "lincolnloop";
    repo = "python-qrcode";
    tag = "v${version}";
    hash = "sha256-5KuE3oQcUtQxD1fJeGgoNpKZNizQVuRiZ+vSI+vi7Dc=";
  };
```

Also, maybe, while here, the `with lib;` in meta could be removed.

And this package has no maintainer. Anybody want to volunteer ? I can be added if no one else is motivated :)

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
