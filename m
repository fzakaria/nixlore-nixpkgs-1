From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: add support for Amnezia Premium official servers
Date: Fri, 09 May 2025 15:48:39 +0000
Message-ID: <405618.rc2081968262@nixpkgs.nixlore.dev>
In-Reply-To: <405618.patch.76e0538fcd79@nixpkgs.nixlore.dev>
References: <405618@nixpkgs.nixlore.dev> <405618.patch.76e0538fcd79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405618#discussion_r2081968262
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -124,6 +124,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  preConfigure = ''
> +    # Add support for Amnezia Premium offcial servers 
> +    # copied from https://github.com/amnezia-vpn/amnezia-client-lite/blob/f45d6b242c1ac635208a72914e8df76ccb3aa44c/macos-signed-build.sh#L14-L19
> +
> +    export DEV_AGW_PUBLIC_KEY="-----BEGIN PUBLIC KEY-----\nMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAwMJbYlGxn3l+0XiGA9I/\nBHK8HX/aet7A9GVL817apDUeL6sdISRBdopv5Y0FdrBHSJWSUdWtVxVazJB46J8x\n327/5H5pi0nkfRbcgxBGSGxhKOvwRe+WPVb2f81jlkenZK46c9C7dNmX/310rlHY\nBwOnZcdw2oKu6hTNDwk3nyUo2v2/leNIMLsv84RlHAX6Tyx5slq8ysewhcmdfv17\nWQjF7albq12ZafTSjtXqDcsrk2oF8mfyzxLjSXbxQHKIDHkfz3SUXCs/H9tt1ydK\n2Yj6nIxv98HESZ8Ng40OZPhHDex8Ru1NjcWlo2EWNM1xT8IqmBT21PLuyzGjNSwG\nOjnm1V2EcjerVmRNhFTJG70RkURD/i2MDbG+ZKpqPtW1uL8wEt2IkSqNfKcf+TF+\nUJZZfm1lDUMpWJ2eWJGrgOUX8/f8v/GB+x4PxUo1m7V/pDLqCUPm3l2dkaM9P0sM\n6lO0+jKqfIFnG1zjc3if7r1YbDsZlyl389q9Hrh7t+Lwj/JXkDxFaTnudM8egaXk\nGX5YxZiEDmCCLRskRwBBUaYffXIpFbI8sO2Xj0J5/im5xtu7TtfJktcPzDL9uyG1\nEbt8oSA4FTzTid6Zwj55YgDfz0FMnNmXh80T1xMzlbi6y+BCuna+I+7McMRo8yz3\nVzzYJ0/J7PpHpXoZv7K1qDsCAwEAAQ==\n-----END PUBLIC KEY-----"
> +    export DEV_AGW_ENDPOINT="http://gw.dev.amzsvc.com:80/"
> +    export DEV_S3_ENDPOINT="https://s3.eu-north-1.amazonaws.com/amnezia-dev/endpoints.json"

Does this thing need a `dev` configuration in the production environment?
