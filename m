From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Mon, 06 Jan 2025 23:14:28 +0000
Message-ID: <368739.c2574090749@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2574090749
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People recommend the following for computing closure sizes
```
nix-store -q --size $(nix-store -qR $(readlink -e /nix/store/… ) ) | \
  awk '{ a+=$1 } END { print a }' | numfmt --to=iec-i
```
