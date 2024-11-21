From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Thu, 21 Nov 2024 18:24:22 +0000
Message-ID: <356826.rc1852651458@nixpkgs.nixlore.dev>
In-Reply-To: <356826.patch.b44c88317a57@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev> <356826.patch.b44c88317a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#discussion_r1852651458
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +  # remove macOS signing
> +  postConfigure = ''
> +    ${lib.getExe jq} 'del(.bundle.macOS.signingIdentity, .bundle.macOS.hardenedRuntime)' src-tauri/tauri.conf.json > tmp.json
> +    mv tmp.json src-tauri/tauri.conf.json
> +  '';
> +  npmConfigHook = npmHooks.npmConfigHook;
> +  checkPhase = "true"; # idk why checks fail, todo

The proper way to disable tests is `doCheck = false;`
