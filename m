From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: 1.6.4 -> 1.6.5, opensnitch-ui: 1.6.4 -> 1.6.5
Date: Sun, 11 Feb 2024 22:13:54 +0000
Message-ID: <276468.rc1485675002@nixpkgs.nixlore.dev>
In-Reply-To: <276468.patch.31b9a9d18c47@nixpkgs.nixlore.dev>
References: <276468@nixpkgs.nixlore.dev> <276468.patch.31b9a9d18c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276468#discussion_r1485675002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -151,40 +167,46 @@ in {
> [...]
> +          ${concatMapStrings ({ file, local }: ''
> +            ln -sf '${file}' "${local}"
> +          '') rules}
> +
> +          if [ ! -f /etc/opensnitchd/system-fw.json ]; then
> +            mkdir -p /etc/opensnitchd
> +            cp "${pkgs.opensnitch}/etc/opensnitchd/system-fw.json" "/etc/opensnitchd/system-fw.json"
> +          fi

Can this be done via tmpfiles?
