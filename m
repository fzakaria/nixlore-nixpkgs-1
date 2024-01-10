From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Wed, 10 Jan 2024 03:30:01 +0000
Message-ID: <279488.rc1446842791@nixpkgs.nixlore.dev>
In-Reply-To: <279488.rc1446839938@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.rc1446839938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1446842791
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/ebpf-usb/package.nix b/pkgs/by-name/eb/ebpf-usb/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  makeWrapperArgs = [
> +    "--set PYTHONUNBUFFERED 1"
> +  ];
> +
> +  pythonPath = with python3Packages; [
> +    bcc
> +    hexdump
> +  ];

Quick explanation: with is a dangerous keyword!

Longer explanation: `with` is a dangerous keyword, it brings all the universe of  `python3Packages` into the scope of this list.

If something in the list is inside python3Packages, then it will be selected with higher priority.
It is what you want for `hexdump` I believe.

If something is not inside, then it will be selected elsewhere.

Now suppose that in the future a new Python package called `bcc` is created and packaged.

Then your expression will fail miserably with (pun not intended) a heisenbug, since it will select bcc from the python3Packages instead of outside it.
