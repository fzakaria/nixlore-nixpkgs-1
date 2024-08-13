From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Tue, 13 Aug 2024 23:32:45 +0000
Message-ID: <333236.rc1716097207@nixpkgs.nixlore.dev>
In-Reply-To: <333236.rc1711070910@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev> <333236.rc1711070910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#discussion_r1716097207
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -87,6 +101,31 @@
> [...]
>      in checked;
>  
> +  # See https://nixos.org/manual/nixpkgs/unstable/#tester-runCommand
> +  runCommand = testers.invalidateFetcherByDrvHash (
> +    {
> +      hash ? pkgs.emptyFile.outputHash,
> +      name,
> +      script,

I think this is fine. It's also called `text` and other strange things.
