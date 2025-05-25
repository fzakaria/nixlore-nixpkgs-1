From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gex: fix Darwin build
Date: Sun, 25 May 2025 21:33:42 +0000
Message-ID: <410749.r2866948490@nixpkgs.nixlore.dev>
In-Reply-To: <410749@nixpkgs.nixlore.dev>
References: <410749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410749#pullrequestreview-2866948490
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

zlib seems to only be needed on Darwin (current Linux builds for gex succeed). Ideally we should make it so zlib is only included for Darwin targets so that gex isn't rebuilt every time zlib is rebuilt, etc

Unless.. @Piturnah do you know if zlib is in fact used on Linux targets? Rust sys crates often vendor C source code and compile on demand if the system dependency can't be found. In that case we'd want to provide zlib and also ensure zlib-sys uses it (the system dependency not it's included source)
