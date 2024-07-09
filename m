From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Tue, 09 Jul 2024 04:50:04 +0000
Message-ID: <292324.c2216508569@nixpkgs.nixlore.dev>
In-Reply-To: <292324@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#issuecomment-2216508569
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was something off with `sem --id`. If anyone reading this is curious, run both commands and compare outputs:
```
# this is good
while read -r i; do sem  -j 50 "sleep 1; echo $i"; done < <(seq 100)
```
```
# this is bad
while read -r i; do sem --id x  -j 50 "sleep 1; echo $i"; done < <(seq 100)
```
I opted for a simple, though not 100% efficient approach (may come back to it later). This seems to work with everything.
