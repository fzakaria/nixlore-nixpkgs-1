From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keylight-cli: init at 1.0.0
Date: Sun, 12 Jan 2025 14:56:08 +0000
Message-ID: <371935.rc1912470014@nixpkgs.nixlore.dev>
In-Reply-To: <371935.patch.f3b1b5902247@nixpkgs.nixlore.dev>
References: <371935@nixpkgs.nixlore.dev> <371935.patch.f3b1b5902247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371935#discussion_r1912470014
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keylight-cli/package.nix b/pkgs/by-name/ke/keylight-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p $out/bin
> +    install -Dm755 keylight.bb $out/bin/keylight
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI tool to control Elgato Key Light devices";
> +    homepage = "https://github.com/versality/keylight-cli";
> +    license = licenses.gpl2;

`licenses.gpl2` is deprecated, consider using `licenses.gpl2Only`. Or `licenses.gpl2Plus` if you meant that, but you'd need to state that in your upstream repo.
See: https://github.com/NixOS/nixpkgs/blob/2fdec2c2e68b7b7845d1ea4e0894c63143e3261b/lib/licenses.nix#L1374
