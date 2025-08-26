From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Tue, 26 Aug 2025 21:45:41 +0000
Message-ID: <399463.rc2302212487@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2271543373@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2271543373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2302212487
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +
> +    for cfg in var/lib/cmk-agent/scripts/super-server/0_systemd/*.{service,socket,fallback}; do
> +      substitute "$cfg" "$out/lib/systemd/system/$(basename $cfg)" \
> +        --replace /usr/bin/waitmax $out/bin/waitmax \
> +        --replace /usr/bin/check_mk_agent $out/bin/check_mk_agent \
> +        --replace /usr/bin/check_mk_caching_agent $out/bin/check_mk_caching_agent \
> +        --replace /usr/bin/cmk-agent-ctl $out/bin/cmk-agent-ctl \
> +        --replace /usr/bin/mk-job $out/bin/mk-job

As these are systemd config files and not all of them contain the specified binaries, I reverted to `--replace-quiet`
