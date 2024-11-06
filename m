From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windterm: init at 2.6.1
Date: Wed, 06 Nov 2024 12:31:50 +0000
Message-ID: <346369.rc1830942912@nixpkgs.nixlore.dev>
In-Reply-To: <346369.rc1830818513@nixpkgs.nixlore.dev>
References: <346369@nixpkgs.nixlore.dev> <346369.rc1830818513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346369#discussion_r1830942912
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

Does the executable require a relative path structure within `$out/windterm` to work properly? If not, we can use commands such as `install -Dm755` to directly put the files in standard locations such as `$out/bin`, `$out/lib` and so on. Also the `./` contains source code so I'm not sure about the intention of copying them over to `$out` as a whole.
