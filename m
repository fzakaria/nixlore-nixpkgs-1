From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbdev: init at 2024-12-13
Date: Sat, 31 Aug 2024 03:34:49 +0000
Message-ID: <334750.rc1739594530@nixpkgs.nixlore.dev>
In-Reply-To: <334750@nixpkgs.nixlore.dev>
References: <334750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334750#discussion_r1739594530
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29534,6 +29534,10 @@ with pkgs;
>  
>    dayon = callPackage ../applications/networking/remote/dayon { };
>  
> +  dbdev = callPackage ../by-name/db/dbdev/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
> +  };
> +
>    ddgr = callPackage ../applications/misc/ddgr { };

By passing `darwin` as an input this is not necessary anymore.
