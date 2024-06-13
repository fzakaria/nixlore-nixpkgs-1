From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitlint-rs: init at 0.1.11
Date: Thu, 13 Jun 2024 22:57:14 +0000
Message-ID: <314696.rc1639027700@nixpkgs.nixlore.dev>
In-Reply-To: <314696.patch.04ed10af5996@nixpkgs.nixlore.dev>
References: <314696@nixpkgs.nixlore.dev> <314696.patch.04ed10af5996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314696#discussion_r1639027700
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commitlint-rs/package.nix b/pkgs/by-name/co/commitlint-rs/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    homepage = "https://keisukeyamashita.github.io/commitlint-rs";
> +    changelog = "https://github.com/KeisukeYamashita/commitlint-rs/releases/tag/${src.rev}";
> +    license = with licenses; [
> +      mit
> +      asl20
> +    ];
> +    mainProgram = "commitlint";
> +    platforms = platforms.linux;

According to the binary distributions on the latst release, this seems to build on a lot more platforms than just linux: https://github.com/KeisukeYamashita/commitlint-rs/releases/tag/v0.1.11

```suggestion
    platforms = with platforms; unix ++ windows;
```
