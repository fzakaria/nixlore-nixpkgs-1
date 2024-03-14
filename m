From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Thu, 14 Mar 2024 08:52:44 +0000
Message-ID: <295600.rc1524475329@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1523760472@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1523760472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1524475329
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    description = "Qt-based GUI to use your ProtonMail account with your local e-mail client";
> +    longDescription = ''
> +      An application that runs on your computer in the background and seamlessly encrypts
> +      and decrypts your mail as it enters and leaves your computer.
> +
> +      To work, use secret-service freedesktop.org API (e.g. Gnome keyring) or pass.
> +    '';
> +    mainProgram = "protonmail-bridge";

Hi @MrFreezeex thanks for reviewing my PR! I deliberately made `protonmail-bridge` and `protonmail-bridge-gui` collide (by having the same binary name). The binary provided by `protonmail-bridge-gui` can still be used via its CLI i.e. `protonmail-bridge --cli`, and I wanted it to be an optional drop-in replacement, so that anyone who has used `protonmail-bridge` in their scripts / services can still use the binary provided by `protonmail-bridge-gui`. I've updated the `meta.description` and `meta.longDescription` to make this clearer. My (probably naive) reasoning is that the CLI only package will be more resilient to version updates, and my +GUI package will likely need new patches etc., so safer to keep them separate, and easier to maintain.
