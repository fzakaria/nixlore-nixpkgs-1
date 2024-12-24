From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 24 Dec 2024 08:31:40 +0000
Message-ID: <367229.rc1896538997@nixpkgs.nixlore.dev>
In-Reply-To: <367229.rc1896536804@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.rc1896536804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1896538997
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -152,11 +159,20 @@ let
> [...]
> -      url = "https://github.com/fish-shell/fish-shell/releases/download/${version}/${pname}-${version}.tar.xz";
> -      hash = "sha256-YUyfVkPNB5nfOROV+mu8NklCe7g5cizjsRTTu8GjslA=";
> +      url = "https://github.com/fish-shell/fish-shell/releases/download/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
> +      hash = "sha256-U0M04Q+FciIU6dr/gqV8w1ASNVI/FvjxMcI0Tk7Jjac=";
> +    };
> +
> +    cargoDeps = rustPlatform.fetchCargoVendor {
> +      inherit (finalAttrs) src;

Which you could use the cargoLock method:
```
  cargoDeps = rustPlatform.importCargoLock {
    lockFile = ./Cargo.lock;
    outputHashes = {
      # Git Hashes here
    };
  };
  ```
