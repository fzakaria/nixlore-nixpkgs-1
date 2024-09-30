From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mihomo-party: init at 1.4.5
Date: Mon, 30 Sep 2024 22:40:13 +0000
Message-ID: <345189.rc1781859788@nixpkgs.nixlore.dev>
In-Reply-To: <345189.patch.6068907aa3ee@nixpkgs.nixlore.dev>
References: <345189@nixpkgs.nixlore.dev> <345189.patch.6068907aa3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345189#discussion_r1781859788
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      }"
> +  '';
> +
> +  meta = {
> +    description = "Another Mihomo GUI";
> +    homepage = "https://github.com/mihomo-party-org/mihomo-party";
> +    mainProgram = "mihomo-party";
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = with platforms; linux ++ darwin ++ windows;
    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
```
