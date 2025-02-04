From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: 1.4.rc2-unstable-2024-05-12 -> 1.4.1
Date: Tue, 04 Feb 2025 11:44:27 +0000
Message-ID: <378848.rc1941016277@nixpkgs.nixlore.dev>
In-Reply-To: <378848.patch.f524f3b3ecd4@nixpkgs.nixlore.dev>
References: <378848@nixpkgs.nixlore.dev> <378848.patch.f524f3b3ecd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378848#discussion_r1941016277
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -48,15 +49,15 @@ let
>    withCD = config.clementine.cd or true;
>    withCloud = config.clementine.cloud or true;
>  in
> -mkDerivation {
> +mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
