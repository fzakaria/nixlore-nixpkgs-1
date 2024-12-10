From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Tue, 10 Dec 2024 16:42:02 +0000
Message-ID: <345554.rc1878449515@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1878267634@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1878267634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1878449515
X-GitHub-Login: gepbird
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

Yes, it works now, thanks!

By the way to test the update script you can downgrade the version (doesn't matter if it doesn't exist), change the hashes (fails with empty has, so usually I just replace a few characters with zeros) then run `nix-shell maintainers/scripts/update.nix --argstr package python312Packages.unblob-native`. After the script finishes you should see the version and hashes changed back
