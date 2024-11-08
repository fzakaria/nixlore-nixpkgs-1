From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: split outputs, better platform support, and general cleanup.
Date: Fri, 08 Nov 2024 02:07:42 +0000
Message-ID: <293962.rc1833604753@nixpkgs.nixlore.dev>
In-Reply-To: <293962.r2422543744@nixpkgs.nixlore.dev>
References: <293962@nixpkgs.nixlore.dev> <293962.r2422543744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293962#discussion_r1833604753
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -169,68 +187,105 @@ stdenv.mkDerivation (self: {
>    ] ++ lib.mapAttrsToList (k: v: lib.cmakeFeature "${k}_URL" "${v}") deps;

What happens with the `"${v}"` here when it’s a `fetchFromGitHub`‐style `.src`?
