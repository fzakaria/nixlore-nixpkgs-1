From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix build on clang 12+
Date: Thu, 23 Nov 2023 11:45:56 +0000
Message-ID: <269340.c1824285256@nixpkgs.nixlore.dev>
In-Reply-To: <269340@nixpkgs.nixlore.dev>
References: <269340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269340#issuecomment-1824285256
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an intermittent failure. I rebased this PR on current master (ab69fd9bc08e87ab1e96c6c13d45d66762830c17) and built it locally on aarch64-darwin, and it evaluated and built correctly.

```
$ nix-build -A postgresql_12.pkgs.postgis
/nix/store/ny7lkyp1nba13n2xl4m9dkqy1nhpx4bk-postgis-3.4.1
$ nix-build -A postgresql_14.pkgs.postgis
/nix/store/kshijifmphg69ibh917rsw2kbq75gpq4-postgis-3.4.1
$ nix-build -A postgresql_16.pkgs.postgis
/nix/store/3dshymmfkcrpi3lcxd71k2w5db10zbz0-postgis-3.4.1
```
