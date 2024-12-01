From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.packagesFromDirectoryRecursive: refactor
Date: Sun, 01 Dec 2024 10:00:17 +0000
Message-ID: <359941.rc1864806983@nixpkgs.nixlore.dev>
In-Reply-To: <359941.rc1864683574@nixpkgs.nixlore.dev>
References: <359941@nixpkgs.nixlore.dev> <359941.rc1864683574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359941#discussion_r1864806983
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -18,7 +18,10 @@ let
>      ;
>  
>    inherit (lib.filesystem)
> +    pathIsDirectory
> +    pathIsRegularFile
>      pathType
> +    packagesFromDirectoryRecursive

No, there's no `rec` on the attrset.  I was surprised as well, as I'd assumed it to be recursive and got an error.
