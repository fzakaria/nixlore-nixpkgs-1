From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Mon, 01 Jul 2024 14:02:33 +0000
Message-ID: <321015.rc1661107823@nixpkgs.nixlore.dev>
In-Reply-To: <321015.patch.b9d225182c39@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev> <321015.patch.b9d225182c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#discussion_r1661107823
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  meta = with lib; {
> +    description = "UI for building, configuring and running Monado, the open source OpenXR runtime";
> +    homepage = "https://gitlab.com/gabmus/envision";
> +    license = licenses.agpl3Only;
> +    mainProgram = "envision";
> +    maintainers = with maintainers; [ pandapip1 Scrumplex ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "UI for building, configuring and running Monado, the open source OpenXR runtime";
    homepage = "https://gitlab.com/gabmus/envision";
    license = lib.licenses.agpl3Only;
    mainProgram = "envision";
    maintainers = with lib.maintainers; [ pandapip1 Scrumplex ];
    platforms = lib.platforms.linux;
  };
```
Avoiding [unnecessary](https://nix.dev/guides/best-practices.html#with-scopes) nested with.
