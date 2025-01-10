From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syzkaller: init at 0-unstable-2024-01-09
Date: Fri, 10 Jan 2025 20:51:06 +0000
Message-ID: <372671.rc1911338003@nixpkgs.nixlore.dev>
In-Reply-To: <372671.rc1911181672@nixpkgs.nixlore.dev>
References: <372671@nixpkgs.nixlore.dev> <372671.rc1911181672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372671#discussion_r1911338003
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  go,
> +  ncurses,
> +}:
> +let
> +  rev = "67d7ec0a69193b2acbb8cdb5109d5505a9128ac5";

It's better for overridability AFAIC (see https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370). This might be particularly bad in this case since if we override `src`, the `postPatch` phase will continue using the old `rev` from the `let in` block and this isn't what we want.

We can actually store `commitDate` and `dateString` inside the derivation itself, using `passthru`:

```nix
passthru = {
  commitDate = "2024-01-09";
  dateString = lib.strings.concatStringsSep "-" [
    (lib.strings.replaceChars [ "-" ] [ "" ] finalAttrs.passthru.commitDate)
    "133700" # dummy time
  ];
};
```
 
Then access them with e.g. `finalAttrs.passthru.dateString`, but I don't know much this pattern is accepted in nixpkgs.
