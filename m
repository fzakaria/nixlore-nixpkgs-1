From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-wallpapers: init at 20.04.0
Date: Sat, 20 Jan 2024 13:08:20 +0000
Message-ID: <279454.rc1460431288@nixpkgs.nixlore.dev>
In-Reply-To: <279454.rc1460109004@nixpkgs.nixlore.dev>
References: <279454@nixpkgs.nixlore.dev> <279454.rc1460109004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279454#discussion_r1460431288
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix b/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = with lib; {
> +    description = "Wallpapers for the Lomiri Operating Environment, gathered from people of the Ubuntu Touch / UBports community";
> +    homepage = "https://gitlab.com/ubports/development/core/lomiri-wallpapers";

Maybe bound to the actual version?
```suggestion
    homepage = "https://gitlab.com/ubports/development/core/lomiri-wallpapers";
    changelog = "https://gitlab.com/ubports/development/core/lomiri-wallpapers/-/blob/${finalAttrs.version}/ChangeLog";
```
