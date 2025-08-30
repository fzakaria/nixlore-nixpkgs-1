From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Sat, 30 Aug 2025 17:13:35 +0000
Message-ID: <408387.rc2312027512@nixpkgs.nixlore.dev>
In-Reply-To: <408387.rc2311957389@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.rc2311957389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2312027512
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -352,6 +356,28 @@ def main():
> [...]
> +                print("TEST MODE: creating and enrolling keys")
> +                try:
> +                    subprocess.run([sbctl, 'create-keys'])
> +                except:
> +                    print('error: failed to create keys', file=sys.stderr)
> +                    sys.exit(1)
> +                try:
> +                    subprocess.run([sbctl, 'enroll-keys', '--yes-this-might-brick-my-machine'])

This is locked behind an internal option only used for nixos tests, the option explicitly says **not** to use it on real systems.
