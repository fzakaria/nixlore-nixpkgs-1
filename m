From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: cherry-pick upstream bug fix affecting tmux
Date: Tue, 15 Jul 2025 12:14:59 +0000
Message-ID: <425291.rc2207318547@nixpkgs.nixlore.dev>
In-Reply-To: <425291.patch.a8e4187b10d4@nixpkgs.nixlore.dev>
References: <425291@nixpkgs.nixlore.dev> <425291.patch.a8e4187b10d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425291#discussion_r2207318547
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
> @@ -113,6 +113,12 @@ stdenv.mkDerivation {
>      )
>      ++ [
>        ./patches/256-color-resources.patch
> +      (fetchPatchFromAUR {

I would normally ask you to use the upstream commit, but the project uses CVS and viewvc with diff generation off... For reference, the revision is: https://cvs.schmorp.de/rxvt-unicode/src/rxvt.h?revision=1.569&view=markup.
