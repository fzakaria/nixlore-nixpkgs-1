From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce sessionizer
Date: Sun, 15 Jun 2025 16:12:18 +0000
Message-ID: <417003.rc2148404748@nixpkgs.nixlore.dev>
In-Reply-To: <417003.patch.9e44043ede1e@nixpkgs.nixlore.dev>
References: <417003@nixpkgs.nixlore.dev> <417003.patch.9e44043ede1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417003#discussion_r2148404748
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sessionizer/package.nix b/pkgs/by-name/se/sessionizer/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Sessionizer helps you to search through your projects and creates custom tmux sessions for them";
> +    homepage = "https://github.com/salfel/sessionizer";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ salfel ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +  };

```suggestion
  meta = {
    description = "Search through your projects and creates custom tmux sessions for them";
    homepage = "https://github.com/salfel/sessionizer";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ salfel ];
    mainProgram = "sessionizer";
  };
```
