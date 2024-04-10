From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aircrack-ng: refactor
Date: Wed, 10 Apr 2024 12:26:50 +0000
Message-ID: <301105.rc1559345680@nixpkgs.nixlore.dev>
In-Reply-To: <301105.rc1559330366@nixpkgs.nixlore.dev>
References: <301105@nixpkgs.nixlore.dev> <301105.rc1559330366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301105#discussion_r1559345680
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/aircrack-ng/default.nix b/pkgs/tools/networking/aircrack-ng/default.nix
> @@ -1,34 +1,101 @@
> [...]
> +
> +  meta = {
> +    description = "WiFi security auditing tools suite";
> +    homepage = "https://www.aircrack-ng.org/";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ caralice ];
> +    platforms = with lib.platforms; builtins.concatLists [ linux darwin cygwin netbsd openbsd freebsd illumos ];
> +    changelog = "https://github.com/${src.owner}/${src.repo}/blob/${src.rev}/ChangeLog";

I'd rather have access to the changelog just by looking at the expression, not through a Nix evaluation.

```suggestion
    changelog = "https://github.com/aircrack-ng/aircrack-ng/blob/${src.rev}/ChangeLog";
```
