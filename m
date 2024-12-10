From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Tue, 10 Dec 2024 15:52:53 +0000
Message-ID: <345554.rc1878359373@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1878267634@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1878267634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1878359373
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unblob-native/default.nix b/pkgs/development/python-modules/unblob-native/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cargoSetupHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
> +
> +  pythonImportsCheck = [ "unblob_native" ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

I hope `nix-update-script` is the right solution :thinking:
