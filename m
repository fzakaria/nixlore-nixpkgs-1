From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Thu, 08 Aug 2024 20:01:53 +0000
Message-ID: <333236.rc1710204162@nixpkgs.nixlore.dev>
In-Reply-To: <333236.rc1710119304@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev> <333236.rc1710119304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#discussion_r1710204162
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -87,6 +101,31 @@
>          else salted;
>      in checked;
>  
> +  # See https://nixos.org/manual/nixpkgs/unstable/#tester-runCommand
> +  runCommand = testers.invalidateFetcherByDrvHash (
> +    {
> +      hash ? "sha256-d6xi4mKdjkX2JFicDIv5niSzpyI0m/Hnm8GGAIU04kY=", # hash value of empty file

Ok, thanks TIL
PS: had to update `emptyFile` to use a modern (SRI-format) hash, but that's fine
