From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 19:32:43 +0000
Message-ID: <373107.rc1922791021@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921665599@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921665599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1922791021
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

>  Putting all of this boilerplate on the numerous avalonia app packages seems like a bad idea.
>
> You're essentially saying that they should have to worry about all their transitive dependencies, which I can't agree with.  It's just not scalable.

Why would it not be scalable? That's literally how it works with binary packages, java, node.js, and more. How is .net more complicated than the micro package hell that is the node environment?
They manage to handle it just fine and we in the .net world now have patchcil which generates build errors in case a dependency is accidentally forgotten so the magic overrides aren't needed anymore.

> > That system is too set in stone, isn't versioned (so it runs on hopes that it'll work for every single version of a given package) and if it doesn't work, there's no escape hatch other than going into .override hell with 3 nested ones.
> 
> There's only one version-specific hack in overrides right now, and it provides a clear benefit IMO.

It doesn't provide enough benefits to outweight the issues it causes.

1. There's no escape hatch nor control over how nor when they're applied. Users have no control nor knowledge over it. Just look at https://github.com/NixOS/nixpkgs/issues/370827 and you'll see how this kind of thing can blow up in people's faces unexpectedly.
2. It totally gets rid of the expectation that everything a package depends on is in its function inputs.
3. It also ruins the entire `.override` scheme for any package using `buildDotnetModule` since users can't replace which `libX11`, `fontconfig`, `libSM` and etc. being used by their own packages.

For me the worst issues are both 1 and 3. They're totally orthogonal to how the entirety of nixpkgs work and locking people in is not what nix is about, it's providing an easy path but still letting people take the reins if they wish to. This just locks them in without providing no flexibility.

This just assumes maintainers don't know what they're doing and tries to hide things from them. They **should** be aware of what the transitive dependencies are and what they need. Our job is to make that easier, not hide it entirely from them.

`autoPatchcilHook` entirely removes the need for overrides since it generates a build error in case a maintainer forgets to add a native dependency and for the case of nuget packages with embedded native libraries, `autoPatchelfHook` can be used together with it.
