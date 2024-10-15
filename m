From: "obvionaoe" <obvionaoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins.addPlugins doesn't seem to work with IntelliJ Idea Ultimate 2024.1
Date: Tue, 15 Oct 2024 14:20:39 +0000
Message-ID: <304951.c2414063599@nixpkgs.nixlore.dev>
In-Reply-To: <304951@nixpkgs.nixlore.dev>
References: <304951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304951#issuecomment-2414063599
X-GitHub-Login: obvionaoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, turns out I was just doing it wrong? I was using custom derivations.
> 
> I was following the example in the original issue above as well as some other references I found, including what I understood from the README:
> 
> > The list can also contain a drv giving a .jar or .zip (this is how you use a plugin not added to nixpkgs)
> 
> This doesn't work. Maybe it did once, but now it no longer does. That will just place the zip/jar into the plugins directory. But the zip needs to be extracted like is done in the `plugins/default.nix`. Then it works. I basically mimicked that.
> 
> Strangely I was also testing the provided plugins in nixpkgs they at first also didn't work, but I never removed all custom plugins, so maybe IntelliJ stopped loading the rest, or I just missed it. I was able to load Nix IDEA after only having "nixidea" in the list. And I'm now also able to add custom plugins:
> 
> ```nix
>   fetchPluginSrc =
>     { url, hash }:
>     let
>       isJar = lib.hasSuffix ".jar" url;
>       fetcher = if isJar then fetchurl else fetchzip;
>     in
>     fetcher {
>       executable = isJar;
>       inherit url hash;
>     };
> 
>   downloadPlugin =
>     {
>       name,
>       version,
>       url,
>       hash,
>     }:
>     let
>       isJar = lib.hasSuffix ".jar" url;
>       installPhase =
>         if isJar then
>           ''
>             mkdir -p $out && cp $src $out
>           ''
>         else
>           ''
>             mkdir -p $out && cp -r . $out
>           '';
>     in
>     stdenv.mkDerivation {
>       inherit name version;
>       src = fetchPluginSrc { inherit url hash; };
>       dontUnpack = isJar;
>       inherit installPhase;
>     };
> 
> nix_idea = downloadPlugin {
>     name = "nix-idea";
>     version = "0.4.0.14";
>     url = "https://downloads.marketplace.jetbrains.com/files/8607/555059/NixIDEA-0.4.0.14.zip";
>     hash = "sha256-oP/tvAqzMSDLJ0Jah1eLJDZIm9WhOZas7lPWrvjWFMM=";
>   };
> ```
> 
> Maybe it would be worth-while to expose that somehow to make this easier?
> 
> I also needed to fix how single JAR file plugins are handled (see above), I don't think that works out of the box how it is right now? At least it didn't for me. Even the code above doesn't work yet. More changes are required, as it now symlinks the JAR into a sub-directory, but it needs to be in the root of "plugins". I'll try to fix that and open a PR.

How exactly? I've been trying and can't get it working...
