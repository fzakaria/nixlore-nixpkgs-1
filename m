From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-mqtt-forwarder: init at 4.3.1
Date: Sat, 23 Nov 2024 14:29:29 +0000
Message-ID: <353917.rc1855203422@nixpkgs.nixlore.dev>
In-Reply-To: <353917.patch.0e70d9b61b70@nixpkgs.nixlore.dev>
References: <353917@nixpkgs.nixlore.dev> <353917.patch.0e70d9b61b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353917#discussion_r1855203422
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix b/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  # Skip tests depending on internet connectivity
> +  checkFlags = [ "--skip=end_to_end" ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

I don't think the gitUpdater updates cargoHash. Try
```
updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
