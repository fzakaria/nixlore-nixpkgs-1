From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood-for-transmission: add floodSettings parameter
Date: Wed, 27 Aug 2025 02:23:12 +0000
Message-ID: <371241.rc2302682148@nixpkgs.nixlore.dev>
In-Reply-To: <371241.rc2301472535@nixpkgs.nixlore.dev>
References: <371241@nixpkgs.nixlore.dev> <371241.rc2301472535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371241#discussion_r2302682148
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
> @@ -1,39 +1,51 @@
> [...]
> +    rm $out/config.json.defaults
>  
>      runHook postInstall
>    '';
>  
> -  meta = with lib; {
> +  postInstall = lib.optionalString (floodSettings != null) ''
> +    echo '${builtins.toJSON floodSettings}' > $out/config.json

IIUC flood-for-transmission already merges the settings in config.json with the defaults: https://github.com/johman10/flood-for-transmission/blob/e8f0f066b0a39680b9511a6f1db58c15e6a3a231/src/helpers/configHelper.js#L56
