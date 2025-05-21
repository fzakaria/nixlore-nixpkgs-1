From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 08:08:34 +0000
Message-ID: <408387.rc2099646211@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2099646211
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -353,6 +353,28 @@ def main():
> [...]
> +
> +            print('signing limine...')
> +            try:
> +                subprocess.run([sbctl, 'sign', '-s', dest_path])
> +            except:
> +                print('error: failed to sign limine', file=sys.stderr)
> +                sys.exit(1)
> +

since the sbctl keys are stored in `/var/lib/sbctl`, it should check whether this directory exists I believe.

though, of course `sbctl sign -s file` will fail if keys haven't been created yet
