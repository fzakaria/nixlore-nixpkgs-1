From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Sat, 25 Jan 2025 21:02:26 +0000
Message-ID: <376792.rc1929609215@nixpkgs.nixlore.dev>
In-Reply-To: <376792.r2574086260@nixpkgs.nixlore.dev>
References: <376792@nixpkgs.nixlore.dev> <376792.r2574086260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792#discussion_r1929609215
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -1,5 +1,3 @@
> -#! @perl@ -w

So, because the caller called this with `perl` directly, this shebang was never used. If anyone _did_ try to use it by the shebang, they'd fall on their face.

https://github.com/NixOS/nixpkgs/blob/e30ca9cd17880a1471e7fad02a24321e02e48d72/pkgs/build-support/buildenv/default.nix#L124
