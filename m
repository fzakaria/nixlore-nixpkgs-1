From: "Wabelbit" <Wabelbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetch-nupkg SkiaSharp.NativeAssets.Linux 3.0.0-preview.4.1
Date: Sun, 30 Aug 2026 19:22:29 +0000
Message-ID: <370827.c5470752594@nixpkgs.nixlore.dev>
In-Reply-To: <370827@nixpkgs.nixlore.dev>
References: <370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370827#issuecomment-5470752594
X-GitHub-Login: Wabelbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into a related problem trying to build a solution that uses SkiaSharp 3.119.4, which failed with `error: auto-patchelf could not satisfy dependency libstdc++.so.6`. The only thing that helped was to apply the override provided above and adding `stdenv.cc.cc.lib` to `nativeBuildInputs`.
The `autoPatchelfIgnoreMissingDeps` for musl seems no longer needed in the current version.
