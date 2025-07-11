From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Fri, 11 Jul 2025 12:02:58 +0000
Message-ID: <392292.rc2200543083@nixpkgs.nixlore.dev>
In-Reply-To: <392292.rc2191809754@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.rc2191809754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2200543083
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
> @@ -1,115 +1,178 @@
> [...]
> +    targetPkgs = fhsTargetPkgs;
> +    extraBwrapArgs = [
> +      "--bind"
> +      "/etc/resolv.conf" # host environment
> +      "/host/etc/resolv.conf" # FHS environment
> +    ];
> +    runScript =
> +      writeScript "expressvpn-daemon-wrapper" # bash

> Please remove the `# bash` comment and do `nixfmt` on all files in this PR. It is available as `pkgs.nixfmt-rfc-style`.

I will fix this. However, I will have to look for a workaround to make neovim correctly syntax highlight the script.
