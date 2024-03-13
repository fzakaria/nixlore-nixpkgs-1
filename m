From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 23:06:11 +0000
Message-ID: <294532.rc1524014060@nixpkgs.nixlore.dev>
In-Reply-To: <294532.rc1523656697@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.rc1523656697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1524014060
X-GitHub-Login: Shawn8901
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

Parts of the structure done here is a result of https://github.com/NixOS/nixpkgs/pull/189398#discussion_r961805387 and  https://github.com/NixOS/nixpkgs/pull/189398#issuecomment-1612019240 and the follow suggustion to use [makeBinPath](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.strings.makeBinPath) for path creation.
I initially suggested on the `extraCompatPackages` pr to not assume that there is a `/bin` folder.
That would it make possible to do your expected result (and would be more similar what i had initially when i did first tests with that before  https://github.com/NixOS/nixpkgs/pull/189398 was raised.

When not using `makeBinPath` we either can drop the whole package content at `$out`, or drop it at `$out/{something}` like suggested. It would be just needed then that `compatibilitytool.vdf`  and  `toolmanifest.vdf` are set correctly.

The overall requirement from steam is that every path listed in `extraCompatPackages` has to have `compatibilitytool.vdf` sitting there and its install_path to point at a `toolmanifest.vdf` (AFAIK).
So by using  `makeBinPath` we need at least 
```
result/
└── bin
     └── compatibilitytool.vdf
```
and the rest is up to decide.
When using `makeBinPath` is no longer "required" we can do directly what you suggested.


So as we are now adding the first compat tool here on my opinion we just to have align the steam module to comply with what we want to do here. 

I am personally up here for any change, dropping everything just in `$out` might be the easiest but was kind of declined on the other PR by https://github.com/NixOS/nixpkgs/pull/189398#discussion_r962180579

So do you have a suggestion how it should be (with the context information i provided by the comment)?
