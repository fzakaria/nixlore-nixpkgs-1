From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnapper: drop nose dependency
Date: Sat, 17 Aug 2024 23:27:56 +0000
Message-ID: <334462.rc1720849885@nixpkgs.nixlore.dev>
In-Reply-To: <334462.patch.303f998cbb4c@nixpkgs.nixlore.dev>
References: <334462@nixpkgs.nixlore.dev> <334462.patch.303f998cbb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334462#discussion_r1720849885
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnapper/default.nix b/pkgs/tools/backup/tarsnapper/default.nix
> @@ -35,23 +39,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>    makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ tarsnap ]}" ];
>  
> -  checkPhase = ''
> -    runHook preCheck
> -    nosetests tests
> -    runHook postCheck
> -  '';
> -

This is unrelated, could you do this in a separate commit? That's generally good practice in case we need to revert anything later.
