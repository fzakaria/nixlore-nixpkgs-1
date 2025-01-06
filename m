From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetch-nupkg SkiaSharp.NativeAssets.Linux 3.0.0-preview.4.1
Date: Mon, 06 Jan 2025 00:53:49 +0000
Message-ID: <370827.c2571829491@nixpkgs.nixlore.dev>
In-Reply-To: <370827@nixpkgs.nixlore.dev>
References: <370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370827#issuecomment-2571829491
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like there's multiple libSkiaSharp.so files [in the package](https://nuget.info/packages/SkiaSharp.NativeAssets.Linux/3.0.0-preview.4.1), the ones outside of runtimes/ are all linked to musl libc, the others seem to be linked to normal gcc.

Older versions of the package don't even have content/ or contentFiles/.  This seems like a packaging error.  Maybe stripping them in our override would be a good idea.
