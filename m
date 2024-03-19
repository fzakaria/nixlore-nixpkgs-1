From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Tue, 19 Mar 2024 15:10:58 +0000
Message-ID: <295600.rc1530584572@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1523760472@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1523760472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1530584572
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

> The binary provided by `protonmail-bridge-gui` can still be used via its CLI i.e. `protonmail-bridge --cli`

@MrFreezeex I was actually mistaken here, it works in other distros, but they use the launcher (with the auto-update stuff) to do this, so I've gone with your suggestion of using a separate `protonmail-bridge-gui` binary, and have patched the desktop entry to use it, and also removed the non-functional desktop entry from the CLI derivation.
