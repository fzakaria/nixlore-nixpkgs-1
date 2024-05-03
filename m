From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Fri, 03 May 2024 06:05:19 +0000
Message-ID: <306981.rc1588774721@nixpkgs.nixlore.dev>
In-Reply-To: <306981.rc1587552121@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.rc1587552121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1588774721
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +(mkCoqDerivation {
> +  pname = "ssprove";
> +  owner = "SSProve";
> +
> +  inherit version;
> +  defaultVersion = with lib.versions; lib.switch [coq.coq-version mathcomp.version] [
> +    { cases = ["8.19" "2.2.0" ]; out = "0.2.0"; }
> +    { cases = ["8.18" "2.1.0" ]; out = "0.2.0"; }

What about using `range "2.1" "2.2"`?
