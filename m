From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Thu, 09 May 2024 06:15:10 +0000
Message-ID: <287565.rc1595012908@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1485191492@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1485191492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1595012908
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/default.nix b/pkgs/servers/pingvin-share/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +let
> +  version = "0.22.0";
> +  src = fetchFromGitHub {
> +    owner = "stonith404";
> +    repo = "pingvin-share";
> +    rev = "v${version}";
> +    hash = "sha256-vQUn2yRelj4j9q5Rkqz305b7Vedv3CSpOh5HMwhWJxs=";

I just noticed that the reason `nixpkgs-update` works for `memos` is because it has a custom `updateScript`. I don't think the bot is gonna work even if we move `src` and `version` into the backend package.

The bot will update the backend's `npmDepsHash`, but it won't update the frontend's `npmDepsHash` so it will leave the package in a broken state. The only way to fix that as far as I'm aware is with a custom `updateScript`.

Personally I think this is out of scope for this PR. However I don't have merge rights so I gotta leave this up to @SuperSandro2000 decide
