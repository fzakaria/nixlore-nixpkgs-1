From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakersafetyd: init at 0.1.9
Date: Tue, 16 Jan 2024 12:20:49 +0000
Message-ID: <281305.rc1453351249@nixpkgs.nixlore.dev>
In-Reply-To: <281305.patch.1cded2d081b6@nixpkgs.nixlore.dev>
References: <281305@nixpkgs.nixlore.dev> <281305.patch.1cded2d081b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281305#discussion_r1453351249
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  installFlags = [
> +    "BINDIR=$(out)/bin"
> +    "UNITDIR=$(out)/lib/systemd/system"
> +    "UDEVDIR=$(out)/lib/udev/rules.d"
> +    "SHAREDIR=$(out)/share"
> +    "TMPFILESDIR=$(out)/lib/tmpfiles.d"
> +    "VARDIR=$(PWD)" # creating files in /var does not make sense in a nix package

Could we substitute/sed that line out instead?  Otherwise, if they start putting files there for some reason rather than just an empty directory, we'll silently lose them.
