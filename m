From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules: improve cross-compilation support
Date: Sun, 02 Jun 2024 21:02:39 +0000
Message-ID: <270242.rc1623652328@nixpkgs.nixlore.dev>
In-Reply-To: <270242.patch.aa8b17baf324@nixpkgs.nixlore.dev>
References: <270242@nixpkgs.nixlore.dev> <270242.patch.aa8b17baf324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270242#discussion_r1623652328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -252,6 +252,16 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
> [...]
>  
> +  # For Ruby-generated binstubs, shebang paths are already in Nix store but for
> +  # ruby used to build the package. Update them to match the host system. Note
> +  # that patchShebangsAuto ignores scripts where shebang line is already in Nix
> +  # store.
> +  fixupPhase = attrs.fixupPhase or ''
> +    runHook preFixup
> +    patchShebangs --update --host $out/${ruby.gemPath}/bin

I think cross bunlder fails here 

```
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/9w2qa550xp0pd002vw4z6hi6cfbyh522-ruby-x86_64-unknown-linux-gnu3.1-nori-2.7.0-x86_64-unknown-linux-gnu/lib/ruby/gems/3.1.0/bin
  Gem home: /nix/store/9w2qa550xp0pd002vw4z6hi6cfbyh522-ruby-x86_64-unknown-linux-gnu3.1-nori-2.7.0-x86_64-unknown-linux-gnu/lib/ruby/gems/3.1.0
  Plugins dir: /nix/store/9w2qa550xp0pd002vw4z6hi6cfbyh522-ruby-x86_64-unknown-linux-gnu3.1-nori-2.7.0-x86_64-unknown-linux-gnu/lib/ruby/gems/3.1.0/plugins
Successfully installed nori-2.7.0
1 gem installed
/nix/store/9w2qa550xp0pd002vw4z6hi6cfbyh522-ruby-x86_64-unknown-linux-gnu3.1-nori-2.7.0-x86_64-unknown-linux-gnu/lib/ruby/gems/3.1.0 /build
removed 'cache/nori-2.7.0.gem'
removed directory 'cache'
/build
Running phase: fixupPhase
patching script interpreter paths in /nix/store/9w2qa550xp0pd002vw4z6hi6cfbyh522-ruby-x86_64-unknown-linux-gnu3.1-nori-2.7.0-x86_64-unknown-linux-gnu/lib/ruby/gems/3.1.0/bin
find: '/nix/store/9w2qa550xp0pd002vw4z6hi6cfbyh522-ruby-x86_64-unknown-linux-gnu3.1-nori-2.7.0-x86_64-unknown-linux-gnu/lib/ruby/gems/3.1.0/bin': No such file or directory
rewriting symlink /nix/store/9w2qa550xp0pd002vw4z6hi6cfbyh522-ruby-x86_64-unknown-linux-gnu3.1-nori-2.7.0-x86_64-unknown-linux-gnu/nix-support/gem-meta/spec to be relative to /nix/store/9w2qa550xp0pd002vw4z6hi6cfbyh522-ruby-x86_64-unknown-linux-gnu3.1-nori-2.7.0-x86_64-unknown-linux-gnu
```
