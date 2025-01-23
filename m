From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: patch netrc parsing bug for password-only entries
Date: Thu, 23 Jan 2025 14:24:56 +0000
Message-ID: <376126.rc1927065472@nixpkgs.nixlore.dev>
In-Reply-To: <376126.rc1926984416@nixpkgs.nixlore.dev>
References: <376126@nixpkgs.nixlore.dev> <376126.rc1926984416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376126#discussion_r1927065472
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = lib.optionals (!stdenv.isDarwin) [

it was only there to prevent a mass-rebuild on darwin for a patch that doesn't effect it. the conditional can now be removed however, this change needs to target the staging branch.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
