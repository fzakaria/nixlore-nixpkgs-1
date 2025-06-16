From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: use new completions
Date: Mon, 16 Jun 2025 12:02:34 +0000
Message-ID: <417218.rc2149819590@nixpkgs.nixlore.dev>
In-Reply-To: <417218.patch.40d5a353e8bc@nixpkgs.nixlore.dev>
References: <417218@nixpkgs.nixlore.dev> <417218.patch.40d5a353e8bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417218#discussion_r2149819590
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -330,11 +332,16 @@ rec {
>              ln -s ${moby}/etc/systemd/system/docker.service $out/etc/systemd/system/docker.service
>              ln -s ${moby}/etc/systemd/system/docker.socket $out/etc/systemd/system/docker.socket
>            ''
> +          # Required to avoid breaking cross builds
> +          + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +            # completion (cli), using named fd

Where is the "named fd"?
