From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetch-nupkg SkiaSharp.NativeAssets.Linux 3.0.0-preview.4.1
Date: Mon, 06 Jan 2025 13:39:00 +0000
Message-ID: <370827.c2573131561@nixpkgs.nixlore.dev>
In-Reply-To: <370827@nixpkgs.nixlore.dev>
References: <370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370827#issuecomment-2573131561
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Older versions of the package don't even have content/ or contentFiles/. This seems like a packaging error. Maybe stripping them in our override would be a good idea.

We could also manually call `autoPatchelf` instead of letting the hook try to patchelf everything. I don't know how those directories are used and removing them might break something (although it doesn't seem like it would currently).
