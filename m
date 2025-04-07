From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envfs: 1.0.6 -> 1.1.0
Date: Mon, 07 Apr 2025 17:01:17 +0000
Message-ID: <393419.rc2031654351@nixpkgs.nixlore.dev>
In-Reply-To: <393419.rc2031610960@nixpkgs.nixlore.dev>
References: <393419@nixpkgs.nixlore.dev> <393419.rc2031610960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393419#discussion_r2031654351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envfs/package.nix b/pkgs/by-name/en/envfs/package.nix
> @@ -1,34 +1,42 @@
> [...]
> -  meta = with lib; {
> +
> +  passthru = {
> +    tests = {
> +      envfs = nixosTests.envfs;
> +    };
> +
> +    updateScript = nix-update-script { };

Isn't that the same as `nix-update --build --commit envfs`?
