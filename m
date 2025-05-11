From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaymsg_workspace: init at 0.1.1
Date: Sun, 11 May 2025 16:32:00 +0000
Message-ID: <406209.rc2083567660@nixpkgs.nixlore.dev>
In-Reply-To: <406209.patch.bc21031be351@nixpkgs.nixlore.dev>
References: <406209@nixpkgs.nixlore.dev> <406209.patch.bc21031be351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406209#discussion_r2083567660
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaymsg_workspace/package.nix b/pkgs/by-name/sw/swaymsg_workspace/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Manage Sway Workspaces Utility";
> +    homepage = "https://github.com/berezowski/swaymsg_worspace";
> +    license = licenses.gpl3Plus;
> +    mainProgram = "swaymsg_workspace";
> +    maintainers = with maintainers; [ berezowski ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Manage Sway Workspaces Utility";
    homepage = "https://github.com/berezowski/swaymsg_workspace";
    changelog = "https://github.com/berezowski/swaymsg_workspace/releases/tag/${finalAttrs.version}";
    license = lib.licenses.gpl3Plus;
    mainProgram = "swaymsg_workspace";
    maintainers = with lib.maintainers; [ berezowski ];
    platforms = lib.platforms.linux;
  };
```
