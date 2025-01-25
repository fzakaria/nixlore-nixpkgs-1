From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: fix undefined reference in version script with llvm bintools
Date: Sat, 25 Jan 2025 15:50:21 +0000
Message-ID: <374721.rc1929566483@nixpkgs.nixlore.dev>
In-Reply-To: <374721.rc1929566157@nixpkgs.nixlore.dev>
References: <374721@nixpkgs.nixlore.dev> <374721.rc1929566157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374721#discussion_r1929566483
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
> @@ -6,58 +6,66 @@
> [...]
> +    outputs = [
> +      "out"
> +      "dev"
> +    ];
> +
> +    KRB5_CONFIG = "${libkrb5.dev}/bin/krb5-config";
> +    nativeBuildInputs = [ autoreconfHook ];
> +    propagatedBuildInputs = [ libkrb5 ];

🤷‍♂️ existed before this PR.
