From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens-bin: init at 1.6.1
Date: Sun, 26 Oct 2025 21:17:13 +0000
Message-ID: <407120.rc2464114829@nixpkgs.nixlore.dev>
In-Reply-To: <407120.patch.a52c90da61a0@nixpkgs.nixlore.dev>
References: <407120@nixpkgs.nixlore.dev> <407120.patch.a52c90da61a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407120#discussion_r2464114829
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens-bin/package.nix b/pkgs/by-name/fr/freelens-bin/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  meta = {
> +    description = "Free IDE for Kubernetes";
> +    longDescription = ''
> +      Freelens is a free and open-source user interface designed for managing Kubernetes clusters. It provides a standalone application compatible with macOS, Windows, and Linux operating systems, making it accessible to a wide range of users. The application aims to simplify the complexities of Kubernetes management by offering an intuitive and user-friendly interface.
> +    '';
> +    homepage = "https://github.com/freelensapp/freelens/";
> +    license = lib.licenses.mit;

This should specify that its pulling in binaries

```suggestion
    license = lib.licenses.mit;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
