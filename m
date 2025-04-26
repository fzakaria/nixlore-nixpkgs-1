From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iota-desktop: init at 2.0.12
Date: Sat, 26 Apr 2025 18:49:21 +0000
Message-ID: <402073.rc2061542193@nixpkgs.nixlore.dev>
In-Reply-To: <402073.patch.7f09234dba82@nixpkgs.nixlore.dev>
References: <402073@nixpkgs.nixlore.dev> <402073.patch.7f09234dba82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402073#discussion_r2061542193
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iota-desktop/package.nix b/pkgs/by-name/fi/firefly-iota-desktop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Firefly IOTA Wallet";
> +    homepage = "https://firefly.iota.org";
> +    changelog = "https://github.com/iotaledger/firefly/releases/tag/desktop-iota-${version}";
> +    license = licenses.asl20;
> +    maintainers = with lib.maintainers; [ mfcrizz ];

using with lib is discouraged 
```suggestion
  meta = {
    description = "Firefly IOTA Wallet";
    homepage = "https://firefly.iota.org";
    changelog = "https://github.com/iotaledger/firefly/releases/tag/desktop-iota-${version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ mfcrizz ];
```
