From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Golang: add support for the `gcflags` attribute
Date: Mon, 29 Jan 2024 16:25:47 +0000
Message-ID: <277609.c1915068764@nixpkgs.nixlore.dev>
In-Reply-To: <277609@nixpkgs.nixlore.dev>
References: <277609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277609#issuecomment-1915068764
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @katexochen, thanks for the idea,  it works though you have to use `"'-gcflags=all=-N -l'"` (i.e. put the whole thing inside `'`s), to work around escaping issues.

---

```nix
caddy = pkgs.caddy.overrideAttrs (final: prev: {
    # upstream ldflags have "-s" "-w" and we don't want that:
    ldflags = [ "-X ${importPath}.CustomVersion=${prev.version}" ];
    GOFLAGS = prev.GOFLAGS ++ [ "'-gcflags=all=-N -l'" ];
    dontStrip = true;
    dontFixup = true;
});
```
