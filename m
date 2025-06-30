From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_=E2=80=98dpkg-1.22.19=E2=80=99_is_marked_as_broken,?= =?utf-8?q?_refusing_to_evaluate.?=
Date: Mon, 30 Jun 2025 01:13:17 +0000
Message-ID: <421057.c3017413849@nixpkgs.nixlore.dev>
In-Reply-To: <421057@nixpkgs.nixlore.dev>
References: <421057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421057#issuecomment-3017413849
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was marked as broken in https://github.com/NixOS/nixpkgs/pull/370245 due to both a build failure as well as a reproducibility issue.

Running `NIXPKGS_ALLOW_BROKEN=1 nix build --print-out-paths --system "aarch64-darwin" .#dpkg --impure` produces a build and outpath `/nix/store/hdz7qimlv4j512v22vdbb9mqdjbi4wbm-dpkg-1.22.20`.

It may be possible assuming the reproducibility issue isn't still present to disable the broken attribute for darwin
