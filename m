From: "Foxboron" <Foxboron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Sat, 30 Aug 2025 14:07:37 +0000
Message-ID: <408387.rc2311957389@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2311957389
X-GitHub-Login: Foxboron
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

Could you guys please not use this without at least giving people a fair warning what this entails?
