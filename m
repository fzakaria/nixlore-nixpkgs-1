From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Sun, 28 Apr 2024 13:45:22 +0000
Message-ID: <303669.rc1582161715@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1581846246@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1581846246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1582161715
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,13 +1,72 @@
> [...]
> -    version = "4.0.0.dev10";
> +    version = "4.0.0.dev12";
> +
> +    pyproject = true;
>  
>      meta = with lib; {
> +      mainProgram = "plover";
>        broken = stdenv.isDarwin;

Given these packages are inaccessible outside of plover (i.e. can't just `nix build nixpkgs#plover.plover_stroke` or similar) perhaps there is no need to have darwin in the list.

I'm not that knowledgeable about all the maintenance burdens and intricacies of packaging, but I believe there are two conflicting goals: one is offer as large set of available packages as possible, to make it an attractive offering as possible, the other is to minimize broken packages.

If we don't mark a package as working when it isn't people might not have the confidence to try building and then contribute a patch saying it's working (perhaps adding themselves to the maintainer list to get notified if it is updated in the future, to test it on their systems too). Given nix is already technically challenging, perhaps we could be fine with this.

Also, hydra won't have prebuilt binaries, not a huge problem for quick to build packages though.

On the maintenance side though, if we mark a package as working when it isn't, it's going to present as a failure which will increase maintenance burden (tracking down why it's failed, getting hold of the system on which it's failed). These probably outweigh the maintenance required to approve PRs adding to the supported systems.

So I would just stick with smaller list of known supported systems here, though what I'm trying to say is, it's not a case of one is strictly better than the other here. I've had a quick look in https://nixos.org/nixpkgs/manual and in [README.md](README.md)/[pkgs/README.md](pkgs/README.md) and couldn't find advice on which to prefer.
