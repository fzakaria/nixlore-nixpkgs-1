From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 23:49:51 +0000
Message-ID: <281650.rc1460018523@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1460004183@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1460004183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1460018523
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  # Patches only relevant for Nixpkgs
> +  patches = [
> +    ./main.patch
> +    ./manage.patch
> +    ./play.patch
> +    ./types.patch
> +    ./utils.patch

All the patches have only one purpose: remove the prompt change of the shell, because in NixOS usually the shell config is declarative and the related .bashrc, .zshrc and config.fish are read-only so the program cannot edit them as occurs in different Linux systems. Maybe we can just add a single comment on top of `patches` with a small description. Something like `Patches to disable prompt change of the shell when a target machine is run due to Nix declarative nature`. UP: added a comment.
