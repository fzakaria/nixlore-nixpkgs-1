From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Wed, 04 Sep 2024 23:27:37 +0000
Message-ID: <339619.rc1744616655@nixpkgs.nixlore.dev>
In-Reply-To: <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1744616655
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -304,192 +308,196 @@ effectiveStdenv.mkDerivation {
> [...]
>      libpng
> -  ] ++ lib.optionals enableTIFF [
> +  ] ++ optionals enableTIFF [
>      libtiff
> -  ] ++ lib.optionals enableWebP [
> +  ] ++ optionals enableWebP [
>      libwebp
> -  ] ++ lib.optionals enableEXR [

As usual, I don't particularly mind and I'm not asking to revert this. But I don't see how one convention is fundamentally better than another, and this didn't necessarily have to be in the diff
