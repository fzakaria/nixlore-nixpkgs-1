From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Sun, 04 May 2025 17:44:49 +0000
Message-ID: <403805.rc2072671283@nixpkgs.nixlore.dev>
In-Reply-To: <403805.rc2072343042@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev> <403805.rc2072343042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#discussion_r2072671283
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -19,8 +20,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-sNLCyIHWDW/8jIrMFCZAqtWsh4SRugqtPR4HaoW/Vzk=";
>    };
>  
> -  buildInputs =
> -    [ libuuid ]
> +  nativeBuildInputs =

> Why did you remove zlib? Will it work on darwin without it?

It didn't have zlib in the build inputs in the first place. I couldn't use the built-in zlib -- it wouldn't compile on Darwin. I was experimenting with linking in a binary zlib; I missed cleaning it out of the inputs after the experiment. (They have a 12 year old version of zlib in source; it was put there to support "possibly downloading modules in the future".)
