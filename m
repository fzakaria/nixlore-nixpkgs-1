From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoraise: init at 5.3
Date: Sun, 20 Oct 2024 10:28:07 +0000
Message-ID: <349777.rc1807765203@nixpkgs.nixlore.dev>
In-Reply-To: <349777.patch.b2458f0af030@nixpkgs.nixlore.dev>
References: <349777@nixpkgs.nixlore.dev> <349777.patch.b2458f0af030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349777#discussion_r1807765203
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "AutoRaise (and focus) a window when hovering over it with the mouse";
> +    homepage = "https://github.com/sbmpost/AutoRaise";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ nickhu ];
> +    mainProgram = "autoraise";
> +    platforms = platforms.darwin;
> +  };

```suggestion
  meta = {
    description = "AutoRaise (and focus) a window when hovering over it with the mouse";
    homepage = "https://github.com/sbmpost/AutoRaise";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ nickhu ];
    mainProgram = "autoraise";
    platforms = lib.platforms.darwin;
  };
```
See #208242
