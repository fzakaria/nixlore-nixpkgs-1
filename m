From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sun, 18 Feb 2024 10:10:34 +0000
Message-ID: <270727.rc1493725673@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1472664989@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1472664989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1493725673
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -0,0 +1,209 @@
> [...]
> +                    )
> +                else:
> +                    composefs_path = ComposefsPath(
> +                        attrs,
> +                        size=os.stat(source).st_size,
> +                        filetype=FileType.file,
> +                        mode=mode,
> +                        payload=target,

ah no, it should be a `payload=target.lstrip('/')`, the path is right but needs to be relative
