From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Tue, 14 Oct 2025 12:52:25 +0000
Message-ID: <421750.c3401658409@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3401658409
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rafaelcga Another suggestion to try is to add openssl to the FHS, i.e.:

```nix
pkgs.zed-editor.fhsWithPackages (pkgs: [ pkgs.openssl ])
```

If that fixes it for you, we can add openssl the zed-editor-fhs by default.
