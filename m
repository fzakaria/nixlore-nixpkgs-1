From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: 1.15.2 -> 1.15.3
Date: Thu, 04 Sep 2025 05:30:26 +0000
Message-ID: <410046.c3251953965@nixpkgs.nixlore.dev>
In-Reply-To: <410046@nixpkgs.nixlore.dev>
References: <410046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410046#issuecomment-3251953965
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spdlog` started requiring new `fmt` in that release. But `lokinet` does this beauty and breaks everything: https://github.com/NixOS/nixpkgs/blob/1db6d3c472c786a90b9eea0bcd0368eb60bf6477/pkgs/by-name/lo/lokinet/package.nix#L23

```nix
  spdlog' = spdlog.override {
    fmt = fmt_9;
  };
```

That needs more untangling than just `spdlog` update.
