From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samfirm-js: init at 0.3.0-unstable-2023-12-27
Date: Mon, 16 Jun 2025 10:37:55 +0000
Message-ID: <416737.rc2149631781@nixpkgs.nixlore.dev>
In-Reply-To: <416737.patch.e1d7968b15a0@nixpkgs.nixlore.dev>
References: <416737@nixpkgs.nixlore.dev> <416737.patch.e1d7968b15a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416737#discussion_r2149631781
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samfirm-js/package.nix b/pkgs/by-name/sa/samfirm-js/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with lib; {
> +    description = "Program for downloading Samsung firmware";
> +    homepage = "https://github.com/DavidArsene/samfirm.js";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ungeskriptet ];
> +    mainProgram = "samfirm-js";
> +  };

```suggestion
  meta = {
    description = "Program for downloading Samsung firmware";
    homepage = "https://github.com/DavidArsene/samfirm.js";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ ungeskriptet ];
    mainProgram = "samfirm-js";
  };
```
Avoid using `with lib`, it's a pretty large scope, and bringing it in slows eval down
