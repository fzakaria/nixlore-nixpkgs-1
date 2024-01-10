From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Wed, 10 Jan 2024 03:23:19 +0000
Message-ID: <279488.rc1446839938@nixpkgs.nixlore.dev>
In-Reply-To: <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1446839938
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

Since `bcc` is not a Python package, do this:

```suggestion
  pythonPath = [ bcc ] ++ (with python3Packages; [
    hexdump
  ]);
```
