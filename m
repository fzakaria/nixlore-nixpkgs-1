From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: auto-update
Date: Fri, 06 Dec 2024 16:03:21 +0000
Message-ID: <361400.rc1873580675@nixpkgs.nixlore.dev>
In-Reply-To: <361400.patch.8292dad52850@nixpkgs.nixlore.dev>
References: <361400@nixpkgs.nixlore.dev> <361400.patch.8292dad52850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361400#discussion_r1873580675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -53,9 +54,18 @@ def fetch_extension_data(uuid: str, version: str) -> Tuple[str, str]:
> [...]
> +    for _ in range(0, 10):
> +        process = subprocess.run(
> +            ["nix-prefetch-url", "--unpack", "--print-path", url], capture_output=True, text=True
> +        )
> +        if process.returncode == 0:
> +            break
> +        else:
> +            print(f"Stderr: {process.stderr}")

This should probably say what failed.
Also use `logging` so that it does not output to stdout.
