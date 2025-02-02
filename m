From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme: Add csr option
Date: Sun, 02 Feb 2025 20:02:27 +0000
Message-ID: <376334.rc1938566777@nixpkgs.nixlore.dev>
In-Reply-To: <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
References: <376334@nixpkgs.nixlore.dev> <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376334#discussion_r1938566777
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -475,7 +476,7 @@ let
>            touch out/renewed
>            echo Installing new certificate
>            cp -vp 'certificates/${keyName}.crt' out/fullchain.pem
> -          cp -vp 'certificates/${keyName}.key' out/key.pem
> +          cp -vp ${certificateKey} out/key.pem

Same as above
```suggestion
          cp -vp '${certificateKey}' out/key.pem
```
