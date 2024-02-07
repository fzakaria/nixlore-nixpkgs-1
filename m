From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bambu-Studio crashes on launch
Date: Wed, 07 Feb 2024 05:19:09 +0000
Message-ID: <286485.c1931304570@nixpkgs.nixlore.dev>
In-Reply-To: <286485@nixpkgs.nixlore.dev>
References: <286485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286485#issuecomment-1931304570
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be the problem:
```
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
```
Mixing packages using `mesa` that is not the same version as your system one is not supported.
Considering `nixos-23.11` does not have `bambu-studio` package at all (as it was added after 23.11 release) there is not much you can do other than switching system to `nixos-unstable` to use it.
(Or trying to overlay it to use your system `mesa` and build it that way could be an option, thought not sure if it will work)
