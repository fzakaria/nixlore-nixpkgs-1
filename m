From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 26 Apr 2025 18:08:01 +0000
Message-ID: <398141.rc2061526232@nixpkgs.nixlore.dev>
In-Reply-To: <398141.rc2061497762@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.rc2061497762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2061526232
X-GitHub-Login: alois31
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

Correct, I think it might even have been me who suggested making it propagated. I decided to add it to nix-eval-jobs for now at least since that's also done in the vendored packaging.
