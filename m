From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Tue, 30 Jul 2024 12:55:29 +0000
Message-ID: <330303.c2258284771@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2258284771
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done! However, I'm feeling the need to refactor the code as there are too many conditional expressions.
I've seen a couple of packages use callPackage to split the code in more files.
I was thinking of taking a different approach and keep all the common attributes in the main file and then deep merging the attributes of a OS specific secondary file.
Darwin for example would add `postPatch`, `makeWrapper` to `nativeBuildInputs`, etc.
While linux would add `autoPatchelfHook`, its related attributes and customization of `postInstall`.
WDYT?

*edit

Here's a draft of what I came up with:

```nix
  osSpecificAttributes =
    if stdenv.isLinux then
      (import ./linux.nix) (inputs // { patterns_src = patterns_src; })
    else if stdenv.isDarwin then
      (import ./darwin.nix) (inputs // { patterns_src = patterns_src; })
    else
      throw "Unsupported system";

in
stdenv'.mkDerivation (
  finalAttrs:
  osSpecificAttributes ({
```
