From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage_2: init at 2.0.0, move tests to runTest
Date: Mon, 23 Jun 2025 21:18:43 +0000
Message-ID: <417549.c2997975611@nixpkgs.nixlore.dev>
In-Reply-To: <417549@nixpkgs.nixlore.dev>
References: <417549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417549#issuecomment-2997975611
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this broke `garage_0_8.tests` eval as:

```
$ nix-instantiate -A garage_0_8.tests
error: attribute 'garage_0' missing
       at pkgs/tools/filesystems/garage/default.nix:95:24:
           94|
           95|       passthru.tests = nixosTests."garage_${lib.versions.major version}";
             |                        ^
           96|
       Did you mean one of garage_1 or garage_2?
```
