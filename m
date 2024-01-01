From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sane: add nixos test
Date: Mon, 01 Jan 2024 21:32:49 +0000
Message-ID: <278131.rc1439087401@nixpkgs.nixlore.dev>
In-Reply-To: <278131.patch.ff893386c55f@nixpkgs.nixlore.dev>
References: <278131@nixpkgs.nixlore.dev> <278131.patch.ff893386c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278131#discussion_r1439087401
X-GitHub-Login: bjornfor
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

Personally I'd add an explanation to the assert: `assert "${text}" in output` -> `assert "${text}" in output, f"failed to find text {text} in scanned image"`
