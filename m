From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Thu, 28 Nov 2024 16:22:25 +0000
Message-ID: <270537.rc1862458435@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1414699234@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1414699234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1862458435
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -154,4 +166,162 @@ in
> [...]
> +    Type:
> +      packagesFromDirectory :: (Path -> AttrSet -> Package) -> Path -> AttrSet
> +  */
> +  packagesFromDirectory =
> +    # `pkgs.callPackage`
> +    callPackage:
> +    # The directory to read package files from
> +    directory:

@Gabriella439, could you clarify the forward-compatibility aspect?  As-is, `packagesFromDirectoryRecursive` will silently ignore any unknown parameter, which seems to me more likely to cause subtle bugs than make things work on older nixpkgs version: presumably, new (optional) parameters would only be introduced (and specified) if they change the function's behaviour.

Having (older versions of) `packagesFromDirectoryRecursive` silently revert to the default behaviour, is then non-compatible (the behaviour is different) but the incompatibility is silent rather than an explicit error.

Sorry for coming rather late to the party: I only learnt of `packagesFromDirectory` yesterday, and it's great!  Thank you and @9999years :heart:
