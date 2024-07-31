From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Wed, 31 Jul 2024 12:08:06 +0000
Message-ID: <310093.rc1698398644@nixpkgs.nixlore.dev>
In-Reply-To: <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1698398644
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pythonImportsCheck = [ "git_autoshare" ];
> +  meta = with lib; {
> +    changelog = "https://github.com/acsone/git-autoshare/releases/tag/${version}";
> +    description = "Git clone wrapper that automatically uses --reference to save disk space and download time.";
> +    homepage = "https://github.com/acsone/git-autoshare";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [yajo];
> +  };

- #208242
```suggestion
  meta = {
    changelog = "https://github.com/acsone/git-autoshare/releases/tag/${version}";
    description = "Git clone wrapper that automatically uses --reference to save disk space and download time.";
    homepage = "https://github.com/acsone/git-autoshare";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ yajo ];
  };
```
