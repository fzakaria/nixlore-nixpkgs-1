From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 15:54:01 +0000
Message-ID: <373107.rc1922601789@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921665599@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921665599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1922601789
X-GitHub-Login: GGG-KILLER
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

> But if we patch a library  (e.g. avalonia) at the source (nuget package), it'll use the patched version everywhere.  It might need to use it during build, for example.

Sure, but then I think there should be a mechanism to enable users to call autopatchcil on their nuget deps instead of depending on overrides. That system is too set in stone, isn't versioned (so it runs on hopes that it'll work for every single version of a given package) and if it doesn't work, there's no escape hatch other than going into `.override` hell with 3 nested ones.

> And then downstream users don't have to worry about patching it again...

They should be aware that it is happening though. It shouldn't be invisible to them. Things should not be "plug and play" in nixpkgs other than a few documented methods.
This invisible patching adds dependencies the end user isn't aware of, changes their nuget dependencies invisibly and in undocumented ways and like I said before, in methods that aren't compatible depending on the version of the dependency.

I get that you wanted to make packaging .NET apps easier with the overrides system, but some things should not be that easy. Maintainers need to be aware of what goes on in their packages.
