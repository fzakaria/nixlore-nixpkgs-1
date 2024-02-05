From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.emporia_vue: init at 0.8.3
Date: Mon, 05 Feb 2024 18:15:14 +0000
Message-ID: <285927.rc1478688288@nixpkgs.nixlore.dev>
In-Reply-To: <285927.patch.57b638490339@nixpkgs.nixlore.dev>
References: <285927@nixpkgs.nixlore.dev> <285927.patch.57b638490339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285927#discussion_r1478688288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix b/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # The latest version of pyemvue on pypi.org is 0.18.0. But ha-emporia-vue
> +  # requires exactly 0.17.2. Patch this to allow >= 0.17.2 in order to allow
> +  # the pypi.org version to work.
> +  #
> +  # Opened issue on github: https://github.com/magico13/ha-emporia-vue/issues/248
> +  # If upstream is fixed, the postPatch step can be removed.
> +  postPatch = ''
> +    sed -e 's|pyemvue==0.17.2|pyemvue>=0.17.2|' -i custom_components/emporia_vue/manifest.json

Please use substituteInPlace with --replace-fail
