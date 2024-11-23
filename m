From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sat, 23 Nov 2024 19:34:56 +0000
Message-ID: <333545.rc1855255603@nixpkgs.nixlore.dev>
In-Reply-To: <333545.rc1855171757@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.rc1855171757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1855255603
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,103 @@
> [...]
> +  '';
> +
> +  patchPhase = ''
> +    #hardcode node
> +    sed -i "/'node_binary'/s:'""':'Nix Controled':" recognize/lib/Service/SettingsService.php
> +
> +    substituteInPlace recognize/lib/**/*.php \
> +      --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${nodejs}/bin/node'"

Oh right, there's a glob. OK yes fine.

> I added a check to validate that we indeed removed all occurrences

Di you push it or am I just not seeing it?
