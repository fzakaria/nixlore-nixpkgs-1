From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Tue, 07 Jan 2025 17:00:50 +0000
Message-ID: <368739.c2575802882@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2575802882
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am i doing this wrong?

```
nix-store -q --size $(nix-store -qR $(readlink -e /nix/store/… ) ) | \
  awk '{ a+=$1 } END { print a }' | numfmt --to=iec-i
numfmt: invalid number: ‘’
```
