From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-preview: init at 0-unstable-2025-06-26
Date: Fri, 27 Jun 2025 05:04:52 +0000
Message-ID: <420244.rc2170790413@nixpkgs.nixlore.dev>
In-Reply-To: <420244.patch.64d601469ca0@nixpkgs.nixlore.dev>
References: <420244@nixpkgs.nixlore.dev> <420244.patch.64d601469ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420244#discussion_r2170790413
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-preview/package.nix b/pkgs/by-name/fz/fzf-preview/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      fzf preview pane. It supports a wide variety of filetypes—including images and
> +      text—and delivers relevant file information in the terminal. The script aims to
> +      be simple, fast, and highly compatible, making it a useful tool for anyone
> +      leveraging fzf for file navigation or search.
> +    '';
> +    homepage = "https://github.com/niksingh710/fzf-preview";
> +    license = lib.licenses.gpl3;
> +    maintainers = [ lib.maintainers.niksingh710 ];

```suggestion
    maintainers = with lib.maintainers; [
      niksingh710
    ];
```
Non-blocking suggestion: `meta.maintainers` is that rare place where it's not an antipattern to use `with`; also separate lines are more diff-friendly, in case someone wants to join your efforts in maintenance
