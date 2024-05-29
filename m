From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_7: 7.1.0 -> 7.1.2
Date: Wed, 29 May 2024 13:14:31 +0000
Message-ID: <314279.rc1618866338@nixpkgs.nixlore.dev>
In-Reply-To: <314279.patch.06ec8f8544da@nixpkgs.nixlore.dev>
References: <314279@nixpkgs.nixlore.dev> <314279.patch.06ec8f8544da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314279#discussion_r1618866338
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix
> @@ -12,30 +12,68 @@ let
> [...]
> 
>    # remove the "--" prefix, abusing undocumented negative substring length
>    sanitize = str:
>      if modulesVersion < 3
>      then builtins.substring 2 (-1) str
>      else str;
> 
> +  unmangle_name = mangledName:

Great that you've invested time into giving the lockfile processing a do-over :pray: their size makes them a bit tough to vet this against, for the time being Ill just note the underscore in this function name as standing out to me :smile:
