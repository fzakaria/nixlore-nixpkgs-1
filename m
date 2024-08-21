From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjj: init at 0.3.1
Date: Wed, 21 Aug 2024 18:28:47 +0000
Message-ID: <335980.rc1725535217@nixpkgs.nixlore.dev>
In-Reply-To: <335980.rc1723680842@nixpkgs.nixlore.dev>
References: <335980@nixpkgs.nixlore.dev> <335980.rc1723680842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335980#discussion_r1725535217
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    jujutsu
> +  ];
> +
> +  meta = with lib; {
> +    description = "TUI for Jujutsu/jj";
> +    homepage = "https://github.com/Cretezy/lazyjj";
> +    license = licenses.asl20;
> +    mainProgram = "lazyjj";

No, every package should have `mainProgram` (where applicable). We specifically did a tree‐wide sweep to add it to get rid of the `pname` heuristic, which is explicitly deprecated. Please add this back.

https://github.com/NixOS/nixpkgs/blob/8c2422921c683254fd46053e9fe449c090b15bc9/lib/meta.nix#L398-L403
