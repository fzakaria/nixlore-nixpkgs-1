From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_=E2=80=98dpkg-1.22.19=E2=80=99_is_marked_as_broken,?= =?utf-8?q?_refusing_to_evaluate.?=
Date: Thu, 31 Jul 2025 14:50:46 +0000
Message-ID: <421057.c3140280634@nixpkgs.nixlore.dev>
In-Reply-To: <421057@nixpkgs.nixlore.dev>
References: <421057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421057#issuecomment-3140280634
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
darwin-rebuild check --flake . --show-trace
```

```text
       … from call site
         at /nix/store/q2hbkyvd9ikks0wprx53piwvk7mngg41-source/pkgs/by-name/ca/cargo-deb/package.nix:47:25:
           46|     wrapProgram $out/bin/cargo-deb \
           47|       --prefix PATH : ${lib.makeBinPath [ dpkg ]}
             |                         ^
           48|   '';
```

Found the root cause. Commented out `pkgs.cargo-deb` and it works now.
