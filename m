From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 06 Aug 2024 17:35:19 +0000
Message-ID: <332752.c2271803132@nixpkgs.nixlore.dev>
In-Reply-To: <332752@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#issuecomment-2271803132
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit unsure about including zstd as default:

- compression level is unclear. `zopfi` and `brotli` default to max, but with `zstd` it's different -- should we use 3? 6? 19? 22? Ultra? Higher decompression levels require more memory.
- I have read somewhere (can't find links handy) that for web server case, zstd may not be as useful as `brotli` due to longer decompression speed, but I may be wrong here.
