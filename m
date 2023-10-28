From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: Late cleanup
Date: Sat, 28 Oct 2023 16:06:25 +0000
Message-ID: <261862.rc1375276332@nixpkgs.nixlore.dev>
In-Reply-To: <261862.rc1375267505@nixpkgs.nixlore.dev>
References: <261862@nixpkgs.nixlore.dev> <261862.rc1375267505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261862#discussion_r1375276332
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
> @@ -100,7 +99,7 @@ stdenv.mkDerivation rec {
>      "--enable-dynamic-linking"
>      "--enable-systemd"
>      "--enable-smtp"
> -    "--with-python-packages=system"

At some point, I think `modules/python-modules/Makefile.am` tries to run setup.py and pip if `[ "$(with_python_packages)" != "none" ]`.
