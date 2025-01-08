From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 08 Jan 2025 09:27:55 +0000
Message-ID: <368739.c2577195404@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2577195404
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay,
Sorry for my dumb brain,
I had to actually understand somewhat about to command now and understood what i needed to do

Here is the runs

```
nix-store -q --size $(nix-store -qR $(readlink -e /nix/var/nix/profiles/system-70-link ) ) |   awk '{ a+=$1 } END { print a }' | numfmt --to=iec-i
9.2Gi
```

I hope i did as i was intended?
