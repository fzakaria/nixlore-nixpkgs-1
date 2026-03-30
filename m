From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 30 Mar 2026 10:36:12 +0000
Message-ID: <379544.rc3008954205@nixpkgs.nixlore.dev>
In-Reply-To: <379544.patch.d351564da017@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev> <379544.patch.d351564da017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#discussion_r3008954205
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/fex.nix b/nixos/modules/virtualisation/fex.nix
> @@ -0,0 +1,337 @@
> [...]
> +      doPatch "$hostPath_32/$hostName" "$hostArgs"
> +    fi
> +
> +    doPatch "$guestPath/$guestName" "$guestArgs"
> +    if [ -f "$guestPath_32/$guestName" ]; then
> +      doPatch "$guestPath_32/$guestName" "$guestArgs"
> +    fi
> +  '';

`$hostPath_32` and `$guestPath_32` are referenced here but never defined in `wrapThunk`

They expand to empty strings so the `if [ -f ... ]` checks silently do nothing, either define them or remove the dead branches
