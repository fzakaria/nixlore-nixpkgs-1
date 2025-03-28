From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Fri, 28 Mar 2025 14:35:07 +0000
Message-ID: <388735.rc2018800967@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2018767084@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2018767084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2018800967
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  # pyproject.toml requires an obsolete version of protobuf,
> +  # but it is not used.
> +  # Upstream issue: https://github.com/unslothai/unsloth-zoo/pull/68
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "protobuf<4.0.0" "protobuf"
> +  '';

Thanks for the suggestion. This works :smiley: . 

Implemented in commit https://github.com/NixOS/nixpkgs/pull/388735/commits/0777d1039905f7c68987419cd366695591f8fca2
