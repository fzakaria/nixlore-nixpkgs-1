From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msbuild-structured-log-viewer: 2.2.476 -> 2.2.490
Date: Sat, 17 May 2025 22:06:14 +0000
Message-ID: <407685.rc2094219691@nixpkgs.nixlore.dev>
In-Reply-To: <407685.rc2094208816@nixpkgs.nixlore.dev>
References: <407685@nixpkgs.nixlore.dev> <407685.rc2094208816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407685#discussion_r2094219691
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
> @@ -14,13 +14,13 @@
>  }:
>  buildDotnetModule (finalAttrs: rec {

`finalAttrs.version` can cause issues when overriding (see #310373). I don't think there is a final consensus on what to use when, but the rule I've made for myself is to only use `finalAttrs` when it would actually benefit overriding.
