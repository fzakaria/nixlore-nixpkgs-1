From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maskprocessor: init at 0.73
Date: Thu, 09 Jan 2025 10:39:22 +0000
Message-ID: <371349.rc1908525942@nixpkgs.nixlore.dev>
In-Reply-To: <371349.rc1905962477@nixpkgs.nixlore.dev>
References: <371349@nixpkgs.nixlore.dev> <371349.rc1905962477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371349#discussion_r1908525942
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maskprocessor/package.nix b/pkgs/by-name/ma/maskprocessor/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/hashcat/maskprocessor";
> +    description = "High-Performance word generator with a per-position configureable charset.";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    changelog = "https://github.com/hashcat/maskprocessor/releases/tag/v${version}";
> +    maintainers = with lib.maintainers; [ ethancedwards8 ];

Because the behavior of `lib.getExe` (https://github.com/NixOS/nixpkgs/pull/246386) was changed a while back. That was followed by https://github.com/NixOS/nixpkgs/pull/297084 which added `meta.mainProgram` to packages with a single binary.
