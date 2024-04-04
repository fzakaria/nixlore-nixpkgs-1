From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 0.3.8
Date: Thu, 04 Apr 2024 22:35:05 +0000
Message-ID: <301155.rc1552531255@nixpkgs.nixlore.dev>
In-Reply-To: <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
References: <301155@nixpkgs.nixlore.dev> <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301155#discussion_r1552531255
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An open-source project to synchronize Tachiyomi manga reading progress and library across multiple devices";
> +    homepage = "https://github.com/SyncYomi/SyncYomi";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ eriedaberrie ];
> +    mainProgram = "syncyomi";
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
  meta = {
    description = "An open-source project to synchronize Tachiyomi manga reading progress and library across multiple devices";
    homepage = "https://github.com/SyncYomi/SyncYomi";
    changelog = "https://github.com/SyncYomi/SyncYomi/releases/tag/v${version}";
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ eriedaberrie ];
    mainProgram = "syncyomi";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```

(removes `meta = with lib;`, adds `meta.changelog`)
