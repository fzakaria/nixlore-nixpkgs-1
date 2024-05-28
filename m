From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftpgo: mark as unfreeRedistributable
Date: Tue, 28 May 2024 12:16:26 +0000
Message-ID: <315159.rc1617140184@nixpkgs.nixlore.dev>
In-Reply-To: <315159.patch.94ddddda61a7@nixpkgs.nixlore.dev>
References: <315159@nixpkgs.nixlore.dev> <315159.patch.94ddddda61a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315159#discussion_r1617140184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sftpgo/default.nix b/pkgs/servers/sftpgo/default.nix
> @@ -58,7 +58,7 @@ buildGoModule rec {
>        local filesystem, encrypted local filesystem, S3 (compatible) Object Storage,
>        Google Cloud Storage, Azure Blob Storage, SFTP.
>      '';
> -    license = licenses.agpl3Only;
> +    license = licenses.unfreeDistributable; # Software is AGPLv3, web UI is unfree

```suggestion
    license = with licenses; [ agpl3Only unfreeDistributable ]; # Software is AGPLv3, web UI is unfree
```
