From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sat, 24 Feb 2024 13:29:58 +0000
Message-ID: <283123.rc1501465754@nixpkgs.nixlore.dev>
In-Reply-To: <283123.patch.941ec05a1225@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.patch.941ec05a1225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1501465754
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -1,29 +1,49 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "gnatprove";
> +  version = "fsf-${gnat_version}_${spark2014.${gnat_version}.commit_date}";
> +
> +  src = spark2014.${gnat_version}.src;
> +
> +nativeBuildInputs = [

indentation messed up.
