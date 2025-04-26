From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 26 Apr 2025 18:03:47 +0000
Message-ID: <398141.rc2061522191@nixpkgs.nixlore.dev>
In-Reply-To: <398141.rc2061497762@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.rc2061497762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2061522191
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
> @@ -24,11 +25,16 @@ stdenv.mkDerivation {
> [...]
> +  buildInputs =
> +    [
> +      nlohmann_json
> +      lix
> +      boost
> +    ]
> +    ++ lib.optionals (lib.versionAtLeast version "2.93") [
> +      capnproto

ah okay! that should be fine then. we could potentially address this need via propagated build inputs as well; the only reason i was a little shaky on wanting to do it as propagated is that it would also affect derivations using lix only for the cli.

either approach is fine.
