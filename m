From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Wed, 12 Jun 2024 11:19:35 +0000
Message-ID: <318872.rc1636286602@nixpkgs.nixlore.dev>
In-Reply-To: <318872.rc1635842160@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev> <318872.rc1635842160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#discussion_r1636286602
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -127,7 +127,14 @@ rec {
> [...]
>    # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
> -  writeText = name: text: writeTextFile { inherit name text; };
> +  writeText = name: text: writeTextFile {
> +    inherit name text;
> +    derivationArgs = rec {
> +      outputHashAlgo = "sha256";
> +      outputHashMode = "flat";
> +      outputHash = builtins.hashString outputHashAlgo (builtins.toString text);

> Aren't all inputs to writeText already pure? Do rebuilds really happen without FODs?

`writeText` just calls `writeTextFile` under the hood, which uses `runCommand` (which uses `stdenv.mkDerivation`, right?).  So calls to `writeText` will rebuild whenever something in `runCommand` / `stdenv.mkDerivation` changes, right?

> Converting all uses of writeText to FOD would require hashes to be specified everywhere throughout NixOS and Home Manager configuration.

Like Sandro said, it is not necessary to manually specify hashes in calls to `writeText`, since the input text is available in Nix, and then the `builtins.hashString` function is used to automatically calculate the hash.

> Name shouldn't change the hash of the FOD, can it?

I don't think that names changes cause hash changes.  However, I believe that the derivation will get rebuilt if the name changes, even if the hash doesn't change.  (I talk about this a little bit in https://functor.tokyo/blog/2023-07-24-fodonuts).
