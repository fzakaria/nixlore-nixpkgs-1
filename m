From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: fix opam sandboxing on nixos
Date: Sun, 29 Dec 2024 18:11:02 +0000
Message-ID: <363770.rc1899172891@nixpkgs.nixlore.dev>
In-Reply-To: <363770.patch.5a51e70e7545@nixpkgs.nixlore.dev>
References: <363770@nixpkgs.nixlore.dev> <363770.patch.5a51e70e7545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363770#discussion_r1899172891
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -23,36 +23,30 @@ stdenv.mkDerivation {
> [...]
>    postInstall = ''
> -    mv $out/bin/opam $out/bin/.opam-wrapped
> -    makeWrapper $out/bin/.opam-wrapped $out/bin/opam \
> -      --argv0 "opam" \
> -      --suffix PATH : ${unzip}/bin:${curl}/bin:${lib.optionalString stdenv.hostPlatform.isLinux "${bubblewrap}/bin:"}${getconf}/bin \
> -      --set OPAM_USER_PATH_RO /run/current-system/sw/bin:/nix/
> +    wrapProgram $out/bin/opam \
> +      --suffix PATH : ${unzip}/bin:${curl}/bin:${lib.optionalString stdenv.hostPlatform.isLinux "${bubblewrap}/bin:"}${getconf}/bin

```suggestion
      --suffix PATH : ${lib.makeBinPath ([ curl getconf unzip ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ])}
```
