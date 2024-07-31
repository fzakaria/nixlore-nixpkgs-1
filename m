From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: kwallet: add the `forceRun` option
Date: Wed, 31 Jul 2024 14:04:57 +0000
Message-ID: <331278.rc1698572081@nixpkgs.nixlore.dev>
In-Reply-To: <331278.patch.40748533919f@nixpkgs.nixlore.dev>
References: <331278@nixpkgs.nixlore.dev> <331278.patch.40748533919f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331278#discussion_r1698572081
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -489,6 +489,20 @@ let
> [...]
> +            For many Wayland-based window managers (Sway, Hyprland, etc),
> +            logging in from a TTY is the only officially supported method
> +            (even though logging in from a Display Manger should work). If you
> +            intend to log-in from a TTY, it is recommended that you enable
> +            this option **and** ensure that `plasma-kwallet-pam.service` is
> +            triggered by `graphical-session.target`.
> +          '';
> +        };

Actually
```suggestion
        ttyUnlock = mkEnableOption null // {
          description = ''
            The auto-lock only works when you log-in from a Display Manager.
            For many Wayland-based window managers (Sway, Hyprland, etc),
            logging in from a TTY is the only officially supported method
            (even though logging in from a Display Manger should work). If you
            intend to log-in from a TTY, it is recommended that you enable
            this option **and** ensure that `plasma-kwallet-pam.service` is
            triggered by `graphical-session.target`.
          '';
        };
```

Here's the documentation: https://github.com/hsjobeki/nixpkgs/blob/migrate-doc-comments/lib/options.nix#L137:C3

the null is there to prevent automatic description like `Whether to enable ....`

Though I think you should make the description more clear like "what it actually enables"
