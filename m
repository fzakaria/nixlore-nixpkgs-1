From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 05 Dec 2023 01:29:52 +0000
Message-ID: <270537.rc1414735445@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1414735445
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +160,193 @@ in
> [...]
> +                else
> +                  abort
> +                    ''
> +                      packagesFromDirectory: Unsupported file type
> +
> +                      File type: ${type}
> +
> +                      Path: ${path}

Error messages in `lib` should look more like this:
```suggestion
                      lib.filesystem.packagesFromDirectory: Unsupported file type ${type} on path ${toString path}
```

Also very important to use `toString path`. Just using `"${path}"` imports the entire path into the store!
