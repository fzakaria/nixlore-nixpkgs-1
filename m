From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Mon, 01 Jan 2024 19:31:26 +0000
Message-ID: <274180.rc1439075266@nixpkgs.nixlore.dev>
In-Reply-To: <274180@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#discussion_r1439075266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3179,7 +3179,10 @@ with pkgs;
>  
>    lilo = callPackage ../tools/misc/lilo { };
>  
> -  logseq = callPackage ../applications/misc/logseq { };
> +  logseq = callPackage ../applications/misc/logseq {
> +    # graphs will not sync without matching upstream's major electron version
> +    electron = electron_27;

We should probably move that back. It is also more cross friendly to keep this in the file.
