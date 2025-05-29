From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Thu, 29 May 2025 16:16:22 +0000
Message-ID: <410796.c2919905527@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2919905527
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And note that I used `nix-update` as it is used more widely, and has optimizations for various fetchers. It'll be more efficient than naive Git updaters.

Make sure to test that the updaters work. E.g. write info for older versions to the Nix files and
```console
$ nix-update --use-update-script ranger
$ nix-update --use-update-script ranger-unstable
```
