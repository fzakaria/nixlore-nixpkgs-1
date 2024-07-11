From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strip NuGet.org signatures from downloaded nupkg files
Date: Thu, 11 Jul 2024 16:48:56 +0000
Message-ID: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NuGet.org [alters packages during upload](https://devblogs.microsoft.com/nuget/introducing-repository-signatures/) by unzipping, adding a signature file to the zip, and re-zipping. This means no local Nix build of a NuGet package can possibly match the version pulled from nuget.org.

https://github.com/NixOS/nixpkgs/blob/8be517b5c9817f2122f27cf8000dda859747adc0/pkgs/build-support/dotnet/make-nuget-deps/default.nix defines how we pull NuGet dependencies.

Would you accept a PR that verifies the downloaded signature if possible (I don't yet know what `dotnet nuget verify` does, but it may be possible to get it to work in the sandbox), and then strips the signature file `signature.p7s` from NuGet.org-downloaded packages before writing the nupkg to the store? That way, in principle in a content-addressed Nix world, it would become possible to locally (reproducibly) build a NuGet package (after adjusting for the fact that NuGet packs are nondeterministic due to zip file timestamps) and have the result be equal to the one that `fetchNuget` gives you.

(This is step 1 of my plan; step 2 would be "make `dotnet pack` reproducible, either here or upstream", and step 3 would be "demonstrate that a content-addressed Nix can skip downloading from NuGet if I've already built my nupkg locally".)

# Maintainers

@corngood is listed in CODEOWNERS; @tie has a bunch of commits that look .NET-specific and therefore might be interested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326345
