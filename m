From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 29 Dec 2024 07:48:14 +0000
Message-ID: <368739.c2564642576@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564642576
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full balance doesn't work on near-full filesystem, that's BtrFS…

Try something like `btrfs balance start -dusage=5 -musage=5 /` and maybe slowly increase the percentage (this tells to relocate records from mostly empty chunks, if any, so hopefully it manages to put them into another chunk without needing to allocate a new one)
