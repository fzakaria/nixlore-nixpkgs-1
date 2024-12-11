From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Wed, 11 Dec 2024 16:35:54 +0000
Message-ID: <333545.rc1880529885@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1880529885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,136 @@
> [...]
> +    # Replace all occurences of node (and check that we actually remved them all)
> +    test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -gt 0
> +    substituteInPlace recognize/lib/**/*.php \
> +      --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${nodejs}/bin/node'" \
> +      --replace-quiet "\$this->config->getAppValueString('node_binary', '""')" "'${nodejs}/bin/node'" \
> +      --replace-quiet "\$this->config->getAppValueString('node_binary')" "'${nodejs}/bin/node'" \
> +      --replace-quiet "\$this->config->getAppValue('node_binary', '""')" "'${nodejs}/bin/node'" \
> +      --replace-quiet "\$this->config->getAppValue('node_binary')" "'${nodejs}/bin/node'"

```suggestion
      --replace-error "\$this->settingsService->getSetting('node_binary')" "'${nodejs}/bin/node'" \
      --replace-error "\$this->config->getAppValueString('node_binary', '""')" "'${nodejs}/bin/node'" \
      --replace-error "\$this->config->getAppValueString('node_binary')" "'${nodejs}/bin/node'" \
      --replace-error "\$this->config->getAppValue('node_binary', '""')" "'${nodejs}/bin/node'" \
      --replace-error "\$this->config->getAppValue('node_binary')" "'${nodejs}/bin/node'"
```
