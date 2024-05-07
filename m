From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: init at 1.0.0
Date: Tue, 07 May 2024 13:54:30 +0000
Message-ID: <306048.rc1592528724@nixpkgs.nixlore.dev>
In-Reply-To: <306048.patch.2fb9ca71b099@nixpkgs.nixlore.dev>
References: <306048@nixpkgs.nixlore.dev> <306048.patch.2fb9ca71b099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306048#discussion_r1592528724
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  pname = "grafana-alloy";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "grafana";
> +    repo = "alloy";
> +    sha256 = "sha256-G+lLxdUnE07QXt2wBcS6K3DVHIS35aKCh0TZCzpNgBE=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
