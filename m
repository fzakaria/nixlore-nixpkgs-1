From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 18:08:08 +0000
Message-ID: <373107.rc1922736657@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921665599@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921665599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1922736657
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -56,19 +59,43 @@ buildDotnetModule rec {
>      # Dependencies of nuget packages w/ native binaries
>      (lib.getLib stdenv.cc.cc)
>      fontconfig
> +
> +    # autoPatchcil
> +    glibc # libdl
> +    gtk3 # libglib-2.0.so.0 libgobject-2.0.so.0 libgtk-3.so.0 libgdk-3.so.0
> +    libGL # libGL.so.1

I don't think it's surprising or error-prone at all for Avalonia.X11 to depend on libX11.  Putting all of this boilerplate on the numerous avalonia app packages seems like a bad idea.

> I get that you wanted to make packaging .NET apps easier with the overrides system, but some things should not be that easy. Maintainers need to be aware of what goes on in their packages.

You're essentially saying that they should have to worry about all their transitive dependencies, which I can't agree with.  It's just not scalable.

> That system is too set in stone, isn't versioned (so it runs on hopes that it'll work for every single version of a given package) and if it doesn't work, there's no escape hatch other than going into .override hell with 3 nested ones.

There's only one version-specific hack in overrides right now, and it provides a clear benefit IMO.
