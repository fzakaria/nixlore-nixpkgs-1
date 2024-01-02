From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sane: add nixos test
Date: Tue, 02 Jan 2024 20:56:59 +0000
Message-ID: <278131.rc1439839265@nixpkgs.nixlore.dev>
In-Reply-To: <278131.rc1439087401@nixpkgs.nixlore.dev>
References: <278131@nixpkgs.nixlore.dev> <278131.rc1439087401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278131#discussion_r1439839265
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sane.nix b/nixos/tests/sane.nix
> @@ -0,0 +1,85 @@
> [...]
> +    # scan with the webcam
> +    machine.succeed("scanimage -o /tmp/scan.png >&2")
> +    machine.copy_from_vm("/tmp/scan.png", "scan")
> +
> +    # the image should contain "${text}"
> +    output = machine.succeed("tesseract /tmp/scan.png -")
> +    print(output)
> +    assert "${text}" in output

done
