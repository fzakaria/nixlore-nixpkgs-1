From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Tue, 19 Mar 2024 15:06:52 +0000
Message-ID: <295600.rc1530576804@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1523760472@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1523760472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1530576804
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

Hi @SebTM, in 121043d31934248a14fa8c34c22fda0b78aab0fd i've stopped this GUI package from colliding with @MrFreezeex's CLI package, they can now both be "installed" simultaneously, with the GUI package not affecting the known to be working CLI package. In the future after having used the GUI daily, it would be good to merge them and document using e.g.
```nix
    (protonmail-bridge.override { withGUI = true; })
```
Or even better would be to have a single package derivation and a module at `nixos/modules/services/networking/protonmail-bridge.nix` with options whether to enable the GUI etc.
