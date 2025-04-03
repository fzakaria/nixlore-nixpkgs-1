From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/fluent-bit: add regression test for #395128
Date: Thu, 03 Apr 2025 19:59:31 +0000
Message-ID: <395625.rc2027652268@nixpkgs.nixlore.dev>
In-Reply-To: <395625.rc2027424976@nixpkgs.nixlore.dev>
References: <395625@nixpkgs.nixlore.dev> <395625.rc2027424976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395625#discussion_r2027652268
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fluent-bit.nix b/nixos/tests/fluent-bit.nix
> @@ -28,12 +28,30 @@ import ./make-test-python.nix (
> [...]
>          systemd.services.fluent-bit.serviceConfig.LogsDirectory = "fluent-bit";
> +
> +        systemd.services.fluent-bit-regression-395128 = {
> +          serviceConfig.Type = "oneshot";
> +          serviceConfig.RemainAfterExit = true;
> +          script = ''
> +            for i in {1..20}; do
> +              # logs get zstd-compressed when larger than 1024 bytes

https://www.freedesktop.org/software/systemd/man/latest/journald.conf.html#Compress=
