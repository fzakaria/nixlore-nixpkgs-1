From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettierd: remove mkYarnPackage usage
Date: Mon, 16 Sep 2024 09:05:21 +0000
Message-ID: <341902.rc1760782961@nixpkgs.nixlore.dev>
In-Reply-To: <341902.patch.bda399c7e842@nixpkgs.nixlore.dev>
References: <341902@nixpkgs.nixlore.dev> <341902.patch.bda399c7e842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341902#discussion_r1760782961
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettierd/package.nix b/pkgs/by-name/pr/prettierd/package.nix
> @@ -1,55 +1,49 @@
> [...]
> -    runHook postBuild
> -  '';
> -
> -  # prettierd needs to be wrapped with nodejs so that it can be executed
> -  postInstall = ''
> -    wrapProgram "$out/bin/prettierd" --prefix PATH : "${nodejs}/bin"
> -  '';
> +  strictDeps = true;

Minor nit, but enabling strictDeps should be done in a separate commit and be clearly stated in the PR title imo.
