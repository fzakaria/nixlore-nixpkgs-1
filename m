From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh extensions are not importable in nested Xonsh session
Date: Sun, 24 Dec 2023 03:07:50 +0000
Message-ID: <276326.c1868421346@nixpkgs.nixlore.dev>
In-Reply-To: <276326@nixpkgs.nixlore.dev>
References: <276326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276326#issuecomment-1868421346
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround, which I don't like, is to add this to my `rc.xsh`:

```
# https://github.com/NixOS/nixpkgs/issues/276326
$PATH = [
    path for path in $PATH
    if not ((p"" / path / "xonsh").exists() and (p"" / path).parts[1] == "nix")
]
```
