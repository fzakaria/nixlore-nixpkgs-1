From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade nodejs_18 dependents in prevision for upcoming EOL
Date: Fri, 18 Apr 2025 13:47:52 +0000
Message-ID: <399749.rc2050652855@nixpkgs.nixlore.dev>
In-Reply-To: <399749.patch.dc8397c07bca@nixpkgs.nixlore.dev>
References: <399749@nixpkgs.nixlore.dev> <399749.patch.dc8397c07bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399749#discussion_r2050652855
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsar/update.mjs b/pkgs/by-name/pu/pulsar/update.mjs
> @@ -1,6 +1,6 @@
>  #!/usr/bin/env nix-shell
>  /*
> -#!nix-shell -i node -p nodejs_18
> +#!nix-shell -i node -p nodejs

I decided to go straight to 22.x because there's nothing in this script that's not using very stable Node.js features, I suspect nodejs_18 was picked because it was the LTS at the time of https://github.com/NixOS/nixpkgs/commit/aa4cf231c4d1d062dd5e91d5d7807da4442c4f5f, so to lower maintenance burden when nodejs_20 gets retired, let's make it target latest LTS instead.
