From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredwg: 0.12.5.6313 -> 0.13.3
Date: Sun, 18 Feb 2024 16:11:36 +0000
Message-ID: <288144.c1951373216@nixpkgs.nixlore.dev>
In-Reply-To: <288144@nixpkgs.nixlore.dev>
References: <288144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288144#issuecomment-1951373216
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the tests.
It seems like the json file that
```
dwgread -v2 -o sample_2000.json ../test/test-data/sample_2000.dwg 2>sample_2000-read.log
```
writes is somehow corrupted and causes
```
dwgwrite -y -v2 sample_2000.json 2>sample_2000-write.log
```
to fail.

Unfortunately, i wasn't able to reproduce these failures when building manually like [described here](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages#Using_nix-shell_for_package_development).
