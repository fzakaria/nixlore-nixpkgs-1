From: "remi-dupre" <remi-dupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dstask: 0.26 -> 0.27 & shell completion
Date: Sat, 22 Mar 2025 13:26:09 +0000
Message-ID: <388299.rc2008772254@nixpkgs.nixlore.dev>
In-Reply-To: <388299.rc2008771689@nixpkgs.nixlore.dev>
References: <388299@nixpkgs.nixlore.dev> <388299.rc2008771689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388299#discussion_r2008772254
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
> @@ -1,29 +1,50 @@
> [...]
>  buildGoModule rec {
>    pname = "dstask";
> -  version = "0.26";
> +  version = "0.27";
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    pkgs.git # system dependency, even for completion generation commands

I'll try this, and add another comment that indicates that it can be removed for next version because https://github.com/naggie/dstask/pull/197 was merged.
