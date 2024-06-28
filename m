From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Fri, 28 Jun 2024 14:37:03 +0000
Message-ID: <312900.rc1658857209@nixpkgs.nixlore.dev>
In-Reply-To: <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1658857209
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +        --replace-quiet '/usr/bin/' "$out/bin/" \
> +        --replace-quiet '/usr/lib/' "$out/lib/" \
> +        --replace-quiet '/usr/share/' "$out/share/"
> +    done < <(grep --files-with-matches --null --recursive '/usr/' .)
> +  '';
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/IMSProg_database_update \

Don't use this as it will wrap the program twice. Use `qtWrapperArgs`: https://nixos.org/manual/nixpkgs/unstable/#qt-runtime-dependencies
