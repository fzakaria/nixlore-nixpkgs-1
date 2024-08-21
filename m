From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 21 Aug 2024 23:58:19 +0000
Message-ID: <331150.c2303314338@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2303314338
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's other errors in the log relating to XDG stuff, however the big issue seems to be GUI resources being missing:
> 
> > `No precompiled XAML found for NexusMods.App.App, make sure to specify x:Class and include your XAML file as AvaloniaResource`
> 
> I guess it could relate to not using the full sln here, however 0.4.1 seems to work fine even with that change...

As for the cause of the issue; I'm not really sure myself.

Normally this sort of thing can happen if you build an Avalonia .NET package with trimming (Or NativeAOT, which requires trimming). If some assembly isn't correctly marked for trimming, or excluded from the 'trimmer', this sort of thing can happen.
However, I'm pretty sure no trimming is going on here; instead some build step from Avalonia might not just be kicking in.

I think instead of looking at runtime errors, it may be better to grab a log of the `build time`, i.e. when the following code gets executed
https://github.com/NixOS/nixpkgs/blob/50703e0c7b195be575d965476680ffeb4946c4f1/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh#L58 . Maybe there's something telling in the build log.
