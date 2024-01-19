From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: fix build due to deprecated C stdint import in vendored dependency
Date: Fri, 19 Jan 2024 16:59:40 +0000
Message-ID: <281918.rc1459350990@nixpkgs.nixlore.dev>
In-Reply-To: <281918.rc1458884242@nixpkgs.nixlore.dev>
References: <281918@nixpkgs.nixlore.dev> <281918.rc1458884242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281918#discussion_r1459350990
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/foxotron/default.nix b/pkgs/applications/graphics/foxotron/default.nix
> @@ -35,6 +35,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-s1eWZMVitVSP7nJJ5wXvnV8uI6yto7LmvlvocOwVAxw=";
>    };
>  
> +  patches = [
> +    ./switch-FBX-to-cpp11-stdint.patch

@OPNA2608 Thank you for digging those up.
I've rebased your suggestion into my original commit and force-pushed the result. I hope that's the correct way to apply this patch?
