From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build failure when building in vm
Date: Tue, 20 May 2025 07:52:18 +0000
Message-ID: <408932.rc2097244108@nixpkgs.nixlore.dev>
In-Reply-To: <408932.rc2097243091@nixpkgs.nixlore.dev>
References: <408932@nixpkgs.nixlore.dev> <408932.rc2097243091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408932#discussion_r2097244108
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -392,6 +392,7 @@ rec {
>  
>        postMount = ''
>          echo "Packing raw image..."
> +        mkdir $out

I usually prefer to stay on the defensive side and use `-p` in case there are more than one directory to create.
