From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Mon, 19 May 2025 16:59:50 +0000
Message-ID: <408387.rc2096154146@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2096154146
X-GitHub-Login: JohnRTitor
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

as I understand it, it just signs limine bootloader itself

however, starting a secure boot system requires a signed initrd and kernel afaik

another thing, lanzaboote also signs fwupd binary and replaces unsigned binary with the signed one, what would be done about that?
