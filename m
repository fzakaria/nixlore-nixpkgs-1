From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.bind: Run named-checkconf on config file
Date: Fri, 14 Mar 2025 17:10:08 +0000
Message-ID: <389406.r2686239440@nixpkgs.nixlore.dev>
In-Reply-To: <389406@nixpkgs.nixlore.dev>
References: <389406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389406#pullrequestreview-2686239440
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `nixosTests.bind` with
```
error: builder for '/nix/store/lb1ipvx1hp5vl9pf57x38xh99ma8a13j-named.conf.drv' failed with exit code 1;
       last 1 log lines:
       > /nix/store/6hj4827v54xbzm97crw678azj2i34cng-named.conf:1: parsing failed: file not found
       For full logs, run 'nix log /nix/store/lb1ipvx1hp5vl9pf57x38xh99ma8a13j-named.conf.drv'.
```
(probably it can't find the zone file, but not sure)

and also please squash the commits into one `nixos/bind: run named-checkconf on config file`
