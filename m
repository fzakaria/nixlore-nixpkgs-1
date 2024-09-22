From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maestro: 1.37.9 -> 1.38.1
Date: Sun, 22 Sep 2024 02:51:42 +0000
Message-ID: <341887.rc1769700045@nixpkgs.nixlore.dev>
In-Reply-To: <341887.patch.011eee0c5579@nixpkgs.nixlore.dev>
References: <341887@nixpkgs.nixlore.dev> <341887.patch.011eee0c5579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341887#discussion_r1769700045
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maestro/package.nix b/pkgs/by-name/ma/maestro/package.nix
> @@ -33,12 +34,26 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/bin/maestro --prefix PATH : "${lib.makeBinPath [ jre_headless ]}"
>    '';
>  
> +  passthru = {
> +    updateScript = writeScript "update-maestro" ''

This'll be a bit cleaner as just `passthru.updateScript = ...`
