From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Mon, 17 Feb 2025 01:53:59 +0000
Message-ID: <377863.rc1957489938@nixpkgs.nixlore.dev>
In-Reply-To: <377863.rc1957404944@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.rc1957404944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1957489938
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
> @@ -26,7 +26,7 @@ browser: args:
>      buildCommand =
>        old.buildCommand
>        + ''
> -        wrapProgram $out/bin/${browser.binaryName} \
> +        wrapProgram "$executablePath" \

This one contains `$out`. Regardless, we'll have to maintain the same shell variable inside the Firefox wrapper buildCommand, so it's probably fine to use it here too. Otherwise we'd have to pass the nix variable calculated in the original wrapper code here, and that's not very obvious.
