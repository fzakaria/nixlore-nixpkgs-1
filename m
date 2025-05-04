From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Sun, 04 May 2025 02:34:27 +0000
Message-ID: <384691.rc2072503032@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2072503032
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -146,8 +146,7 @@ let
>            (lib.cmakeBool "ice" iceSupport)
>          ]
>          ++ lib.optionals iceSupport [
> -          "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
> -          "-D CMAKE_PREFIX_PATH=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"

From your commit message:
> zeroc-ice does not have separate lib and dev outputs

But it does have separate outputs? Am I missing something?
