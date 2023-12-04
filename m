From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Mon, 04 Dec 2023 21:13:16 +0000
Message-ID: <271166.rc1414506919@nixpkgs.nixlore.dev>
In-Reply-To: <271166.rc1410604099@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.rc1410604099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1414506919
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sgfutils/default.nix b/pkgs/games/sgfutils/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, imagemagick
> +, makeFontsConf
> +}:
> +stdenv.mkDerivation
> +{
> +  pname = "sgfutils";
> +  version = "unstable-2017-11-27";
> +  buildInputs = [ openssl makeWrapper ] ++ lib.optionals stdenv.isDarwin [ iconv ];

I agree this is minor and frankly I would probably not request this myself to be honest. Anyway I would suggest we follow @mweinelt's suggestion as a gesture of a good will since he did most of the work for reviewing this PR.

@ggPeti Could you move `buildInputs` above the `buildPhase`. I think we ideally want to make everyone involved happy with the merge.
