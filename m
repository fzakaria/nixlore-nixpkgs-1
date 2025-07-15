From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jdk8
Date: Tue, 15 Jul 2025 12:21:31 +0000
Message-ID: <425323.c3073388859@nixpkgs.nixlore.dev>
In-Reply-To: <425323@nixpkgs.nixlore.dev>
References: <425323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425323#issuecomment-3073388859
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For anyone trying to disentangle this issue, I looked at recent changes and reverting [4f3fd5b](https://github.com/NixOS/nixpkgs/commit/4f3fd5b70e2fb50670f11e1da9d6310dcaf3f667) appears to fix the issue:
> > ```
> > diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> > index a6913dc9bdc8..73e2ba9dfcdf 100644
> > --- a/pkgs/development/compilers/openjdk/generic.nix
> > +++ b/pkgs/development/compilers/openjdk/generic.nix
> > @@ -427,8 +427,6 @@ stdenv.mkDerivation (finalAttrs: {
> >  
> >    buildFlags = if atLeast17 then [ "images" ] else [ "all" ];
> >  
> > -  separateDebugInfo = true;
> > -  __structuredAttrs = true;
> >  
> >    # -j flag is explicitly rejected by the build system:
> >    #     Error: 'make -jN' is not supported, use 'make JOBS=N'
> > ```
> 
> hi, how can i apply this patch? i tried:
> 
> ```nix
> environment.systemPackages = with pkgs; [
>     (jdk8.overrideAttrs (finalAttrs: previousAttrs: {
>         patches = previousAttrs.patches ++ [ ./openjdkfix.patch ];
>     }))
> ];
> ```
> 
> with openjdkfix.patch containing the code block 1:1
> 
> alternatively, if i'm doing something colossally wrong, or i have to pray to nix gods to fix this and merge it into unstable quick enough, is there a way to replace jdk8 with temurin-bin or remove the dependency on jdk8 for modrinth-app?

You can't apply a patch to a nix derivation, since patches are applied to the source code of the package. To apply the change suggested above, you would need to fork this repository, commit the change and use your forked repository as the nixpkgs source for your system.

You can, however, create an overlay which can replace/change packages in the `pkgs` variable.

Something like (not tested)

```nix
nixpkgs.overlays = [
  (final: prev: {
    jdk8 = final.temurin-bin-8;
  })
];
```

which makes all packages that use `jdk8` instead use `temurin-bin-8`.
