From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 17:25:07 +0000
Message-ID: <294532.rc1523656697@nixpkgs.nixlore.dev>
In-Reply-To: <294532@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523656697
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  buildCommand = ''
> +    runHook preBuild
> +    mkdir -p $out/{bin,opt}
> +    tar -C $out/opt --strip=1 -x -f $src
> +    ln -s $out/opt/toolmanifest.vdf $out/bin/toolmanifest.vdf
> +    install -Dm644 $out/opt/compatibilitytool.vdf $out/bin/compatibilitytool.vdf

Alright, so what this does is create a structure like this:

```
result/
├── bin
│   ├── compatibilitytool.vdf
│   └── toolmanifest.vdf -> /nix/store/397njgf44bqpqaf7dk9q272z17nhmbjb-proton-ge-custom/opt/toolmanifest.vdf
└── opt
    ├── compatibilitytool.vdf
    ├── filelock.py
    ├── files
    ├── LICENSE
    ├── LICENSE.OFL
    ├── PATENTS.AV1
    ├── proton
    ├── proton_3.7_tracked_files
    ├── protonfixes
    ├── toolmanifest.vdf
    ├── user_settings.sample.py
    └── version
```

I don't understand what this is intended to do.

Neither of the files in bin are executables and rather than a subdirectory, the contents are placed in `opt/` directly?

I would have expected the output of this to look like this instead:

```
result/
├── compatibilitytool.vdf
├── toolmanifest.vdf -> /nix/store/397njgf44bqpqaf7dk9q272z17nhmbjb-proton-ge-custom/toolmanifest.vdf
└── GE-Proton9-1
    ├── compatibilitytool.vdf
    ├── filelock.py
    ├── files
    ├── LICENSE
    ├── LICENSE.OFL
    ├── PATENTS.AV1
    ├── proton
    ├── proton_3.7_tracked_files
    ├── protonfixes
    ├── toolmanifest.vdf
    ├── user_settings.sample.py
    └── version
```

but I don't know how steam interprets this. From the "documentation" I'd assume that the search path includes directories to be searched; just like `~/.steam/root/compatibilitytools.d/` is searched.

Another topic I'd like to outline is whether all of this should rather be in a special output or have a `usr/share/steam/compatibilitytools.d/` inside the package. I'd gravitate towards having a separate `compatibilitytool` output where the files are arranged like the second tree which the option would select.
