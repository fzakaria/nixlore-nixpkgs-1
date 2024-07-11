From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Thu, 11 Jul 2024 18:23:01 +0000
Message-ID: <326345.c2223608213@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2223608213
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a big change I've been working on that is essentially doing your step 3, and maybe some of step 2?

What I have:

- a consistent output for .net packages (currently `share/nuget/packages`)
- nupkgs are unpacked and patched in fetch, instead of buildDotnetModule.
- NUGET_PACKAGES is built by sdk hooks from build the inputs
- fetch-deps is changed to be based on the package derivation (as is done with VMR already)

The branch is here if you want to take a look.  It's still a bit rough: https://github.com/corngood/nixpkgs/tree/dotnet-unpacked-packages

I've learned quite a bit about manually packing and unpacking packages, package directories vs. sources, restore vs tool restore vs paket, etc, etc.

Ideally I'd like to get to the point where we can just automatically configure something like NUGET_FALLBACK_PACKAGES and not have any .nupkg files in the nix store at all, but there are various quirks in the tools that are blocking that.

One consideration with repacking nupkgs is that unless they are uncompressed, runtime dependencies will be obfuscated.  In my branch I've just kept the .nupkg files in the same outputs as the unpacked packages, which is now NUGET_PACKAGES is normally structured.  It's also an annoying bit of redundancy.

As for your step 1:

> then strips the signature file signature.p7s from NuGet.org-downloaded packages before writing the nupkg to the store

I _haven't_ done any work on this yet, but it's something that's been on my mind.  If we could get that done, I think it would simplify and speed up nuget-to-nix considerably, since it wouldn't have to search for a deterministic package source.  It could even allow mirrors to be determined.
