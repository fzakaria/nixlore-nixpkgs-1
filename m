From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Mon, 19 Aug 2024 20:45:06 +0000
Message-ID: <334700.rc1722329458@nixpkgs.nixlore.dev>
In-Reply-To: <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1722329458
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  pkgs,
> +  fetchFromGitHub,
> +  writeShellApplication,
> +}:
> +writeShellApplication {

Since we're using `writeShellApplication`, we don't have a `version` or `src` attributes, but they're pretty useful to have, so we can do something like this:

```suggestion
let
  name = "reSnap";
  version = "2.5.2";

  src = fetchFromGitHub {
    owner = "cloudsftp";
    repo = "reSnap";
    rev = "v${version}";
    hash = "sha256-P+q5NMGtXE2XCcGGHZJGw8RoOqJSHSv7oyMLkn/ltfY=";
  };
in
writeShellApplication {
  inherit name;

  runtimeInputs = [
    feh
    ffmpeg
    imagemagick_light
    lz4
  ];

  text = "${src}/reSnap.sh";

  meta = {
    description = " Take screnshots of your reMarkable tablet over SSH";
    homepage = "https://github.com/cloudsftp/reSnap";
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ _404wolf ];
    mainProgram = "reSnap";
  };
}
```

Also, the latest git revision seems to be the same as the latest tagged release (2.5.2), so we should use that, instead. 

Can you update the commit message and the PR title to reflect this?
