From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: init at 2.24.11.85
Date: Fri, 21 Jun 2024 10:20:42 +0000
Message-ID: <321464.rc1648765380@nixpkgs.nixlore.dev>
In-Reply-To: <321464.r2132329040@nixpkgs.nixlore.dev>
References: <321464@nixpkgs.nixlore.dev> <321464.r2132329040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321464#discussion_r1648765380
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/whatsapp/default.nix b/pkgs/os-specific/darwin/whatsapp/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "whatsapp";
> +  version = "2.24.11.85";
> +
> +  src = fetchzip {
> +    extension = "zip";
> +    name = "WhatsApp.app";
> +    url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${version}&extension=zip&configuration=Release&branch=relbranch";
> +    sha256 = "sha256-vbgym7AfRi6kzZVMPRA6lP+6pL8cXnR7yt9hWPnt3+E=";

```suggestion
    url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=relbranch";
    hash = "sha256-vbgym7AfRi6kzZVMPRA6lP+6pL8cXnR7yt9hWPnt3+E=";
```
