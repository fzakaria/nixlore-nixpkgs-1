From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syzkaller: init at 0-unstable-2024-01-09
Date: Fri, 10 Jan 2025 20:01:23 +0000
Message-ID: <372671.rc1911184407@nixpkgs.nixlore.dev>
In-Reply-To: <372671.patch.32b0c77a7e67@nixpkgs.nixlore.dev>
References: <372671@nixpkgs.nixlore.dev> <372671.patch.32b0c77a7e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372671#discussion_r1911184407
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  fetchFromGitHub,
> +  go,
> +  ncurses,
> +}:
> +let
> +  rev = "67d7ec0a69193b2acbb8cdb5109d5505a9128ac5";
> +  commitDate = "2024-01-09";
> +  version = "unstable-${commitDate}";

Unstable version should start with `0` if there are no tags:

```suggestion
  version = "0-unstable-${commitDate}";
```

Actually, `version` is only used once inside the derivation, so there is no used in defining it in the `let in` block. I think this is better:

```nix
let
  commitDate = "2024-01-09";
  dateString = lib.strings.concatStringsSep "-" [
    (lib.strings.replaceStrings [ "-" ] [ "" ] commitDate)
    "133700" # dummy time
  ];
in
stdenv.mkDerivation (finalAttrs: {
  pname = "syzkaller";
  version = "0-unstable-${commitDate}";
```
