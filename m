From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 20:50:30 +0000
Message-ID: <396271.rc2030267585@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030240457@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030267585
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    openssl
> +    icu
> +    mysql80 # Provides libmysqlclient.so for the bundled Qt SQL plugin
> +
> +    libdrm
> +  ];
> +
> +  preFixup = ''

Just to clarify the execution order, the `preFixup` phase actually runs after the `installPhase` completes but before the main fixup hooks (like `autoPatchelfHook` and `wrapQtAppsHook`) run. The placement of the `preFixup = ''...'';` block within the derivation's attribute set doesn't change when it executes during the build. Please correct me if I am wrong.
