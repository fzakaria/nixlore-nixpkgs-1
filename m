From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteo-qt: init at 3.4
Date: Sat, 21 Sep 2024 13:47:07 +0000
Message-ID: <343502.rc1769563627@nixpkgs.nixlore.dev>
In-Reply-To: <343502.patch.377462189133@nixpkgs.nixlore.dev>
References: <343502@nixpkgs.nixlore.dev> <343502.patch.377462189133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343502#discussion_r1769563627
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
> +
> +  meta = with lib; {
> +    description = "System tray application for weather status information";
> +    homepage = "https://github.com/dglent/meteo-qt";
> +    changelog = "https://github.com/dglent/meteo-qt/blob/${src.rev}/CHANGELOG";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ linuxissuper ];

```suggestion
  meta = {
    description = "System tray application for weather status information";
    homepage = "https://github.com/dglent/meteo-qt";
    changelog = "https://github.com/dglent/meteo-qt/blob/${src.rev}/CHANGELOG";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ linuxissuper ];
```
