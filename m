From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Thu, 18 Apr 2024 19:13:08 +0000
Message-ID: <295283.rc1571246897@nixpkgs.nixlore.dev>
In-Reply-To: <295283.patch.53d13d417fc2@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.patch.53d13d417fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1571246897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix b/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +    set -e
> +
> +    dirname="pkgs/development/tools/gauge/plugins/${pname}"
> +
> +    currentVersion=$(nix eval --raw -f default.nix gaugePlugins.${pname}.version)
> +
> +    latestTag=$(curl https://api.github.com/repos/${repo}/releases/latest | yq ".tag_name")

We should optional take a GITHUB_TOKEN here. See other update scripts how to do that. Otherwise we might quite fast run into rate limits.
