From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Sun, 18 Aug 2024 04:52:00 +0000
Message-ID: <329938.rc1720893259@nixpkgs.nixlore.dev>
In-Reply-To: <329938.patch.2158e6a1b997@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev> <329938.patch.2158e6a1b997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#discussion_r1720893259
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -59,13 +62,16 @@ stdenv.mkDerivation rec {
>      pkg-config
>      vala
>      wrapGAppsHook3
> +    cmake
> +    umockdev

Is `cmake` a new dependency due to "Switch all git submodules to meson subprojects" ([release notes](https://phosh.mobi/releases/rel-0.41.0/#phosh-0410-1))?

If they have stopped using git submodules then we could probably remove `fetchSubmodules = true;` from the source fetchers.


And is `umockdev` required for building or unit tests? If the latter then it should be in `nativeCheckInputs`.
