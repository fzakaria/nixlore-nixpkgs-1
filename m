From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 05 Dec 2023 01:26:22 +0000
Message-ID: <270537.rc1414733774@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1414733774
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -34,19 +46,19 @@ in
> [...]
> -      # The filesystem root is the only path where `dirOf / == /` and
> -      # `baseNameOf /` is not valid. We can detect this and directly return
> -      # "directory", since we know the filesystem root can't be anything else.
> -      else if dirOf path == path
> -      then "directory"
> -      else (readDir (dirOf path)).${baseNameOf path}
> -    );
> +      # Nix <2.14 compatibility shim

Don't run code formatters unless it's really necessary (which I don't think is the case here).
