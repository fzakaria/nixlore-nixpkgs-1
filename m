From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Mon, 19 May 2025 17:26:11 +0000
Message-ID: <408387.rc2096197821@nixpkgs.nixlore.dev>
In-Reply-To: <408387.rc2096154146@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.rc2096154146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2096197821
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -353,6 +353,14 @@ def main():
> [...]
> +        if config('secureBoot'):
> +            print('signing limine...')
> +            try:
> +                subprocess.run([os.path.join(config('additionalData')['sbctl'], 'bin', 'sbctl'), 'sign', '-s', dest_path])
> +            except:
> +                print('error: failed to sign limine', file=sys.stderr)
> +                sys.exit(1)
> +

The kernel and initrd are hashed and have their hashes written to the limine config file.
On the nix side of things panicOnChecksumMismatch is set, meaning that limine refuses to boot the kernel/initrd, if the hash is mismatched.
The config hash is enrolled in the limine binary before signing it and limine will therefore refuse to load the config if the checksum differs.

As for fwupd, i should probably take care of that.
