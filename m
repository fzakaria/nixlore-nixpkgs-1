From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}cockpit: add branding + small fixes
Date: Mon, 02 Jun 2025 14:28:13 +0000
Message-ID: <413033.rc2121326403@nixpkgs.nixlore.dev>
In-Reply-To: <413033.patch.395b4112402c@nixpkgs.nixlore.dev>
References: <413033@nixpkgs.nixlore.dev> <413033.patch.395b4112402c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413033#discussion_r2121326403
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -62,16 +69,28 @@ in
> [...]
> -    # generate cockpit settings
> -    environment.etc."cockpit/cockpit.conf".source = settingsFormat.generate "cockpit.conf" cfg.settings;
> +    environment.etc = {
> +      # generate cockpit settings
> +      "cockpit/cockpit.conf".source = settingsFormat.generate "cockpit.conf" cfg.settings;
> +
> +      # Add "Web console: ..." line to issue and MOTD
> +      "issue.d/cockpit.issue" = {

why both?

which service provides this functionality?
