From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Wed, 03 Apr 2024 15:16:29 +0000
Message-ID: <301260.rc1549955603@nixpkgs.nixlore.dev>
In-Reply-To: <301260.r1977158602@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.r1977158602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1549955603
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract-vmlinux/package.nix b/pkgs/by-name/ex/extract-vmlinux/package.nix
> @@ -0,0 +1,58 @@
> +# Extracts <linux-latest-src>/scripts/extract-vmlinux as package. As this script
> +# is rather basic and generic, we do not need to care about the specific Linux
> +# src version from that we get the script.
> +
> +{ lib
> +, linux_latest # kernel package to get the source tree from

Usually for this sort of thing we use linuxHeaders (see e.g. bpftools), because we don't really want things depending on linux_latest.
