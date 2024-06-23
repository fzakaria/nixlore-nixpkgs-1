From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Sun, 23 Jun 2024 10:09:15 +0000
Message-ID: <312900.rc1650036353@nixpkgs.nixlore.dev>
In-Reply-To: <312900.rc1640199529@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.rc1640199529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1650036353
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +        --replace-quiet '/usr/lib/' "$out/lib/" \
> +        --replace-quiet '/usr/share/' "$out/share/"
> +    done < <(grep --files-with-matches --null --recursive '/usr/' .)
> +  '';
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/IMSProg_database_update \
> +      --suffix PATH : "${lib.makeBinPath [ gnome.zenity wget ]}"

Done :smile:
