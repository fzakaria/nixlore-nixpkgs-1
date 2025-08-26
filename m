From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood-for-transmission: add floodSettings parameter
Date: Tue, 26 Aug 2025 16:03:56 +0000
Message-ID: <371241.rc2301472535@nixpkgs.nixlore.dev>
In-Reply-To: <371241.patch.a44c86abe985@nixpkgs.nixlore.dev>
References: <371241@nixpkgs.nixlore.dev> <371241.patch.a44c86abe985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371241#discussion_r2301472535
X-GitHub-Login: ambroisie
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

Should it be merged with `config.json.defaults`?
