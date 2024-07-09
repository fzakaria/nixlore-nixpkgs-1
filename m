From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Tue, 09 Jul 2024 09:36:43 +0000
Message-ID: <312900.rc1670138271@nixpkgs.nixlore.dev>
In-Reply-To: <312900.rc1658856065@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.rc1658856065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1670138271
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/IMSProg_database_update \
> +      --prefix PATH : "${lib.makeBinPath [ gnome.zenity wget ]}"
> +  '';
> +
> +  meta = with lib; {

Thanks for the pointer, fixed with https://github.com/NixOS/nixpkgs/commit/5ce8db90a86534f5dadfdeeee466dfe4c4e6619c
