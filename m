From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] claude-squad: init at 1.0.10
Date: Fri, 11 Jul 2025 05:44:48 +0000
Message-ID: <424155.rc2199665333@nixpkgs.nixlore.dev>
In-Reply-To: <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev> <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155#discussion_r2199665333
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    description = "Terminal application for managing multiple AI coding agents in isolated workspaces";
> +    homepage = "https://github.com/smtg-ai/claude-squad";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ ];
> +    mainProgram = "cs";
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Terminal application for managing multiple AI coding agents in isolated workspaces";
    homepage = "https://github.com/smtg-ai/claude-squad";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "cs";
    platforms = lib.platforms.unix ++ lib.platforms.darwin;
  };
```
1. `with lib` is discouraged, for it's a large scope, and things might get messy and confusing
2. The upstream seems to support Darwin (Mac) as well, but `platforms.unix` doesn't include it. Hence the concatenation.
3. Maintainers must be set, new packages can't be orphaned since the beginning. Add your entry to `maintainers/maintainet-list.nix` (consult the docs in the checklist, how to).
