From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cables: init at 0.3.2
Date: Mon, 30 Sep 2024 21:23:14 +0000
Message-ID: <345452.rc1781749361@nixpkgs.nixlore.dev>
In-Reply-To: <345452.patch.927c06e0aa52@nixpkgs.nixlore.dev>
References: <345452@nixpkgs.nixlore.dev> <345452.patch.927c06e0aa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345452#discussion_r1781749361
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Standalone version of cables, a tool for creating beautiful interactive content.";
> +    homepage = "https://cables.gl/standalone";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rubikcubed ];
> +    platforms = [ "x86_64-linux" ];

Platforms are meant to show which platforms the software supports. If we don't support it in nixpkgs, we mark it as broken (so someone can come and try to fix it if they want to). Make sure to add `stdenv` to the arguments up top.

```suggestion
    platforms = with platforms; linux ++ darwin ++ windows;
    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
```
