From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Tue, 07 May 2024 19:17:31 +0000
Message-ID: <309886.rc1592952871@nixpkgs.nixlore.dev>
In-Reply-To: <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1592952871
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    meta = with lib; {
> +      description = "BombSquad is a free, multiplayer, arcade-style game for up to eight players that combines elements of fighting games and first-person shooters (FPS)";
> +      homepage = "https://ballistica.net";
> +      changelog = "https://ballistica.net/downloads?display=changelog";
> +      license = with licenses; [mit unfree];
> +      maintainers = with maintainers; [syedahkam];
> +      platforms = lib.platforms.linux;
> +      mainProgram = "bombsquad";

```suggestion
    meta = {
      description = "BombSquad is a free, multiplayer, arcade-style game for up to eight players that combines elements of fighting games and first-person shooters (FPS)";
      homepage = "https://ballistica.net";
      changelog = "https://ballistica.net/downloads?display=changelog";
      license = with lib.licenses; [mit unfree];
      maintainers = with lib.maintainers; [syedahkam];
      mainProgram = "bombsquad";
      platforms = lib.platforms.linux;
```
- Using `with lib;` is discouraged, you can learn more about it here https://nix.dev/guides/best-practices.html#with-scopes and here #293767
- Sorted alphabetically
