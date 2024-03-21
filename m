From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] payme: fix version number string
Date: Thu, 21 Mar 2024 11:38:53 +0000
Message-ID: <297480.rc1533727440@nixpkgs.nixlore.dev>
In-Reply-To: <297480.rc1532337421@nixpkgs.nixlore.dev>
References: <297480@nixpkgs.nixlore.dev> <297480.rc1532337421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297480#discussion_r1533727440
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
> @@ -13,6 +13,13 @@ buildGoModule rec {
>  
>    vendorHash = null;
>  
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.gitRefName=v${version}"
> +    "-X main.gitCommit=416d53e3f518898a0411889a5af08e8d9858e70e"

I searched the nixpkgs repository for possible solutions. There seem to be two solutions to this. The first is to hard code the commit like I did in commit f4f5a30 (see [1](https://github.com/NixOS/nixpkgs/blob/f16f1016e6d1ab3253d1f83829f0c5241ecb9aaf/pkgs/by-name/cr/crc/package.nix#L15), [2](https://github.com/NixOS/nixpkgs/blob/f16f1016e6d1ab3253d1f83829f0c5241ecb9aaf/pkgs/tools/security/notary/default.nix#L6) or [3](https://github.com/NixOS/nixpkgs/blob/f16f1016e6d1ab3253d1f83829f0c5241ecb9aaf/pkgs/servers/blockbook/default.nix#L21) for previous work). Then there is the second option, which stores the commit in a temporary file to use later (see [1](https://github.com/NixOS/nixpkgs/blob/d7427e08de168ffc96cd59662934792be39390e4/pkgs/tools/security/scorecard/default.nix#L25), [2](https://github.com/NixOS/nixpkgs/blob/936ae679c9888b4c7adecc39189d4d68e72b25c0/pkgs/by-name/or/orchard/package.nix#L17) or [3](https://github.com/NixOS/nixpkgs/blob/936ae679c9888b4c7adecc39189d4d68e72b25c0/pkgs/by-name/or/orchard/package.nix#L17) for previous work).

The second option seems the most automated one. I tried using this second option, with a temporary COMMIT file, but could not get it to work. Even though it works if I try to build one of the other packages linked above.

```nix
  src = fetchFromGitHub {
    owner = "jovandeginste";
    repo = "payme";
    rev = "v${version}";
    hash = "sha256-WE/sAs0VSeb5UKkUy1iyjyXtgDmlQhdZkw8HMMSbQiE=";
    leaveDotGit = true;
    postFetch = ''
      git -C $out rev-parse HEAD > $out/COMMIT
      find "$out" -name .git -print0 | xargs -0 rm -rf
    '';
  };

  [...]
  
  preBuild = ''
    ldflags+=" -X main.gitCommit=$(cat COMMIT)"
  '';
```

The build fails as it can't find the COMMIT file. I don't know if it's never created (as in the postFetch is not executed) or if I am pointing to the wrong location in the preBuild step?

```
cat: COMMIT: No such file or directory
```

Any idea what I am missing here?
