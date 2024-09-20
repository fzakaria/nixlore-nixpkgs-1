From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: include dart SDK builder by default
Date: Fri, 20 Sep 2024 19:59:11 +0000
Message-ID: <343337.rc1769189439@nixpkgs.nixlore.dev>
In-Reply-To: <343337.rc1769184142@nixpkgs.nixlore.dev>
References: <343337@nixpkgs.nixlore.dev> <343337.rc1769184142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343337#discussion_r1769189439
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -17,7 +17,22 @@
>  , sourceRoot ? "source"
>  , packageRoot ? (lib.removePrefix "/" (lib.removePrefix "source" sourceRoot))
>  , gitHashes ? { }
> -, sdkSourceBuilders ? { }
> +, sdkSourceBuilders ? {

Yeah my suggestion allows for removing the dart attribute since it's the base attr set which you merge the variable onto. So not specifying dart would keep the default but overriding dart does override it.
