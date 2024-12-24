From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 01:08:59 +0000
Message-ID: <348390.rc1896255795@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896189136@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896189136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896255795
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnspy/wrapper.nix b/pkgs/by-name/dn/dnspy/wrapper.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    passthru = {
> +      unwrapped = dnspy;
> +
> +      updateScript = writeShellScript "update-dnspy" ''
> +        ${lib.getExe nix-update} "dnspy.unwrapped"
> +        "$(nix-build -A "$UPDATE_NIX_ATTR_PATH.unwrapped.fetch-deps" --no-out-link)"
> +      '';

I don't think it's worth it for 2 lines. I think the real solution is making nix-update run fetch-deps? Other packages would benefit from it aswell
