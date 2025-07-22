From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 22 Jul 2025 11:37:22 +0000
Message-ID: <399266.c3102343644@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-3102343644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin:
```
FileNotFoundError: [Errno 2] No such file or directory: 'xcodebuild'
```
If you don't know how/want to deal with this, just add:
```nix
badPlatforms = [
  # FileNotFoundError: [Errno 2] No such file or directory: 'xcodebuild'
  lib.systems.inspect.patterns.isDarwin
];
```
to `meta`.
