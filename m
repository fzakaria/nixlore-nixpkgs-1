From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Sun, 22 Sep 2024 20:31:45 +0000
Message-ID: <342670.rc1770630247@nixpkgs.nixlore.dev>
In-Reply-To: <342670.patch.12aa00e31bae@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev> <342670.patch.12aa00e31bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#discussion_r1770630247
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-packagelock-deps/default.nix b/pkgs/build-support/dotnet/add-packagelock-deps/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    let
> +      projectFiles = attrs.dotnetProjectFiles ++ attrs.dotnetTestProjectFiles;
> +      dynamicLockFiles = fromJSON (
> +        readFile (
> +          runCommand "lockfile-discovery"
> +            {
> +              inherit projectFiles;
> +              sourceDir = "${attrs.src}";

I should probably add something like `Configuration = attrs.dotnetBuildType` here. Maybe wrapping in `lib.optionalAttrs` to allow the project file to use its own default when it's not specified in the nix config.
