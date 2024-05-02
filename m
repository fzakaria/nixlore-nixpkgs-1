From: "sertel" <sertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Thu, 02 May 2024 13:17:59 +0000
Message-ID: <306981.rc1587622285@nixpkgs.nixlore.dev>
In-Reply-To: <306981.rc1587552121@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.rc1587552121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1587622285
X-GitHub-Login: sertel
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

I'm not a big fan of the `isGe` option because I do not know whether SSProve is compatible with the next verison of mathcomp. For the version that I listed, I have CI jobs that attest that.

Would the mathcomp guys take care of the compatibility issues on upgrade? Then I would be fine with this change.
