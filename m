From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fork-cleaner: init at 2.3.1
Date: Sun, 14 Apr 2024 23:50:04 +0000
Message-ID: <303817.rc1564989933@nixpkgs.nixlore.dev>
In-Reply-To: <303817.patch.1b8431ab0d2b@nixpkgs.nixlore.dev>
References: <303817@nixpkgs.nixlore.dev> <303817.patch.1b8431ab0d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303817#discussion_r1564989933
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fork-cleaner/package.nix b/pkgs/by-name/fo/fork-cleaner/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      description = "Quickly clean up unused forks on your github account";
> +      homepage = "https://github.com/caarlos0/fork-cleaner";
> +      changelog = "https://github.com/caarlos0/fork-cleaner/releases/tag/${version}";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [isabelroses];
> +      mainProgram = "fork-cleaner";
> +    };
> +  }

This is trivial, but the convention is to use `with lib;` for the `meta` block.
```suggestion
    meta = with lib; {
      description = "Quickly clean up unused forks on your github account";
      homepage = "https://github.com/caarlos0/fork-cleaner";
      changelog = "https://github.com/caarlos0/fork-cleaner/releases/tag/${version}";
      license = licenses.mit;
      maintainers = with maintainers; [isabelroses];
      mainProgram = "fork-cleaner";
    };
  }
```
