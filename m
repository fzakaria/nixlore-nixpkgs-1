From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide `key` attribute for anonymous modules created with mkRemovedOptionModule and mkRenamedOptionModule
Date: Sun, 04 May 2025 11:43:58 +0000
Message-ID: <398456.rc2072594676@nixpkgs.nixlore.dev>
In-Reply-To: <398456.patch.76ed50ea6a06@nixpkgs.nixlore.dev>
References: <398456@nixpkgs.nixlore.dev> <398456.patch.76ed50ea6a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398456#discussion_r2072594676
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1488,6 +1488,7 @@ let
>      optionName: replacementInstructions:
>      { options, ... }:
>      {
> +      key = "removedOptionModule#" + concatStringsSep "_" optionName;

- `#` is commonly used for identifying a component within a resource/document/file, but `removedOptionModule` isn't like a structure of things.

- Let's make the serialization [injective](https://en.wikipedia.org/wiki/Injective_function) with `toJSON`. (This may also be quicker with fewer interpreted function calls, but probably not measurably so)

```suggestion
      key = "removedOptionModule:" + builtins.toJSON optionName;
```
