From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windterm: init at 2.6.1
Date: Wed, 06 Nov 2024 10:55:46 +0000
Message-ID: <346369.rc1830818513@nixpkgs.nixlore.dev>
In-Reply-To: <346369.patch.2adf6658c18f@nixpkgs.nixlore.dev>
References: <346369@nixpkgs.nixlore.dev> <346369.patch.2adf6658c18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346369#discussion_r1830818513
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windterm/package.nix b/pkgs/by-name/wi/windterm/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    cp -r ./* $out/windterm/
> +    chmod 755 $out/windterm/
> +    cat > $out/windterm/profiles.config <<EOF
> +    ${builtins.toJSON profiles}
> +    EOF
> +    find $out/windterm -type f -exec chmod 644 {} +
> +    find $out/windterm -type d -exec chmod 755 {} +
> +    chmod +x $out/windterm/WindTerm

These files should not be copied over as a whole? Are there anything preventing us from copying each file to standard location directly?
