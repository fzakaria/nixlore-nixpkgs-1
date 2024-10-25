From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splice.nix: improve performance with early cut-off
Date: Fri, 25 Oct 2024 01:49:30 +0000
Message-ID: <350295.rc1815890328@nixpkgs.nixlore.dev>
In-Reply-To: <350295.rc1811789931@nixpkgs.nixlore.dev>
References: <350295@nixpkgs.nixlore.dev> <350295.rc1811789931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350295#discussion_r1815890328
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -170,5 +170,5 @@ in
>  
>    # Haskell package sets need this because they reimplement their own
>    # `newScope`.
> -  __splicedPackages = splicedPackages // { recurseForDerivations = false; };
> +  __splicedPackages = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;

Run 1 with that
![image](https://github.com/user-attachments/assets/be0d1c3a-3fbe-49a8-8c9b-a8c53fe288cb)

Run 2
![image](https://github.com/user-attachments/assets/aca052cb-8992-4b1f-899e-3d1a5457c4ba)
