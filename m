From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexical: init at 0.5.2
Date: Tue, 02 Apr 2024 07:31:50 +0000
Message-ID: <300802.rc1547300796@nixpkgs.nixlore.dev>
In-Reply-To: <300802.rc1547063414@nixpkgs.nixlore.dev>
References: <300802@nixpkgs.nixlore.dev> <300802.rc1547063414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300802#discussion_r1547300796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  in ''
> +    substituteInPlace "$out/bin/start_lexical.sh" --replace 'elixir_command=' 'elixir_command="${elixir}/bin/"'
> +    rm "$out/bin/activate_version_manager.sh"
> +    ln -s ${activate_version_manager} "$out/bin/activate_version_manager.sh"
> +
> +    mv "$out/bin" "$out/binsh"
> +
> +    makeWrapper "$out/binsh/start_lexical.sh" "$out/bin/lexical" --set RELEASE_COOKIE lexical

I made the change.
