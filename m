From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Thu, 11 Jul 2024 19:35:48 +0000
Message-ID: <326345.c2223731780@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2223731780
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're not able to find one by the time you have something to test, I'll dig something up.

> dotnet pack is nondeterministic because of zip file timestamps;

In my branch I'm planning on using `strip-nondeterminism` for that.  I'd actually like to make a general purpose hook, which could be used on both fetched and built packages.

This is a bit off topic, but my idea for that is something along the lines of:

1. install (e.g. `dotnet pack`) puts .nupkg file in $out/share/nuget/packages
2. `preFixup` hook unpacks all .nupkgs into NUGET_PACKAGES compatible structure
3. regular `fixup` can run and patch shebangs, shared libs etc
4. `postFixup` hook (optionally?) re-packs the nupkg
