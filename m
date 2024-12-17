From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Tue, 17 Dec 2024 17:46:04 +0000
Message-ID: <360844.rc1888960371@nixpkgs.nixlore.dev>
In-Reply-To: <360844.patch.25569750ccc0@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev> <360844.patch.25569750ccc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#discussion_r1888960371
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    mkdir -p $out/share
> +    cp -r -t $out/share .next node_modules dist config package.json
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    makeWrapper '${nodejs}/bin/node' "$out/bin/jellyseerr" \

Instead of setting `WorkingDirectory` on the Systemd service, we could set `--chdir` in [the wrapper script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L23). That would have the benefit that the executable can be ran easily on the command line as well.
