From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 02:54:31 +0000
Message-ID: <348184.rc1797967074@nixpkgs.nixlore.dev>
In-Reply-To: <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1797967074
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-blame-someone-else/package.nix b/pkgs/by-name/gi/git-blame-someone-else/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      A simple script to spoof a git commit as someone else. Created as a joke, not recommended for production use.
> +    '';
> +    homepage = "https://github.com/jayphelps/git-blame-someone-else";
> +    license = licenses.mit;
> +    maintainers = ["https://github.com/WGrav01"];
> +    mainProgram = "git-blame-someone-else";
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Blame someone else for your bad code.";
    longDescription = ''
      A simple script to spoof a git commit as someone else.
    '';
    homepage = "https://github.com/jayphelps/git-blame-someone-else";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [wgrav01];
    mainProgram = "git-blame-someone-else";
    platforms = lib.platforms.all;
  };
```
Same as in the old `package.nix`
