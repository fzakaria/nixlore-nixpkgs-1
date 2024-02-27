From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: add assertion for partition label length
Date: Tue, 27 Feb 2024 16:37:34 +0000
Message-ID: <291825.rc1504586542@nixpkgs.nixlore.dev>
In-Reply-To: <291825.patch.4d59ace14f96@nixpkgs.nixlore.dev>
References: <291825@nixpkgs.nixlore.dev> <291825.patch.4d59ace14f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291825#discussion_r1504586542
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/repart.nix b/nixos/modules/system/boot/systemd/repart.nix
> @@ -10,6 +10,20 @@ let
> [...]
> +    let
> +      maxLabelLength = 36; # GPT_LABEL_MAX defined in systemd's gpt.h
> +      labelLength = builtins.stringLength definition.Label;
> +    in
> +    {
> +      assertion = definition ? Label -> maxLabelLength >= labelLength;
> +      message = ''
> +        The partition label '${definition.Label}' defined for '${fileName}' is ${toString labelLength},

oops, messed up the message here..
