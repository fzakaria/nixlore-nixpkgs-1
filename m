From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:52:58 +0000
Message-ID: <346043.rc1786832630@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786087337@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786087337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786832630
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +        postUnpack =
> +          super.postUnpack or ""
> +          + lib.concatMapStrings (
> +            file:
> +            if baseNameOf file == "meson.build.in" then
> +              "substitute ${lib.escapeShellArg "${file}"} \"$sourceRoot/meson.build\" --subst-var version\n"
> +            else
> +              "cp ${lib.escapeShellArg "${file}"} \"$sourceRoot/\"${lib.escapeShellArg (baseNameOf file)}\n"

Interpolating the string creates a string with a path to the file in the store. Passing the path directly without interpolation escapes the path of the repo’s working copy. The derivation needs the path in the store.

```
nix-repl> x = ./.

nix-repl> lib.escapeShellArg x
"'/private/tmp/pathfun'"

nix-repl> lib.escapeShellArg "${x}"
"'/nix/store/qbmszpvj2vav8xzshvyswva7565kdbzx-pathfun'"
```
