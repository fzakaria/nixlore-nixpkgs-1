From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:18:12 +0000
Message-ID: <530353.rc3406716433@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406716433
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612231812.fGyM3gUqPTFJEnBez84mWDNW4aFvU1dpPGxzSXQQZOY@z>

> diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    # process.py spawns connection-manager.py via QProcess(sys.executable, …),
> +    # bypassing the Nix wrapper. Place it in site-packages so the relative
> +    # path lookup in process.py resolves correctly at runtime.
> +    cp $src/connection-manager.py \
> +       $out/${python3.sitePackages}/connection-manager.py
> +
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp $src/*.svg $out/share/icons/hicolor/scalable/apps

I think being explicit about which `*.svg` files should be installed is better here, since they don't live inside some `icons` folder upstream
