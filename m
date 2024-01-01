From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoci: Add version literal and shell completions
Date: Mon, 01 Jan 2024 02:00:00 +0000
Message-ID: <263801.rc1438949220@nixpkgs.nixlore.dev>
In-Reply-To: <263801.patch.198c47dd90a3@nixpkgs.nixlore.dev>
References: <263801@nixpkgs.nixlore.dev> <263801.patch.198c47dd90a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263801#discussion_r1438949220
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoci/default.nix b/pkgs/tools/misc/diffoci/default.nix
> @@ -16,12 +19,30 @@ buildGoModule rec {
> [...]
> +        --zsh <(${diffoci}/bin/${pname} completion zsh)
> +    '';
> 
>    meta = with lib; {
>      description = "Diff for Docker and OCI container images";
>      homepage = "https://github.com/reproducible-containers/diffoci/";
>      license = licenses.asl20;
> +    mainProgram = pname;

Unfortunately, `meta.mainProgram` has already been added to `diffoci` as part of #270366 (which seemingly opened a month after your PR).

Meaning, this PR will no longer eval if you rebase it on the latest master, because `mainProgram` is defined twice (in two different lines).

Please rebase and then remove your `mainProgram` addition in favor of the one from #270366, so eval will continue to work.

(Yes, it's annoying, sorry)
