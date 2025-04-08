From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Tue, 08 Apr 2025 08:01:58 +0000
Message-ID: <346940.rc2032629117@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2032629117
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -315,7 +315,7 @@ rec {
>          modules = [
>            configuration
>            versionModule
> -          ./maintainers/scripts/ec2/amazon-image.nix

We should probably add a comment about it's deprecation if that's your plan?

Not sure if could outright kill it because there's probably(?) people using `amazonImageZfs` and we don't really have good story for that with repart. 

Having `amazonImage` and `amazonImageZfs` while both depend on completely different implementations sound confusing for users.
