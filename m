From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmy-lua-code-style: init at 1.5.7
Date: Sun, 05 Jan 2025 15:43:04 +0000
Message-ID: <323401.rc1903295645@nixpkgs.nixlore.dev>
In-Reply-To: <323401.patch.6154b41419f3@nixpkgs.nixlore.dev>
References: <323401@nixpkgs.nixlore.dev> <323401.patch.6154b41419f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323401#discussion_r1903295645
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmy-lua-code-style/package.nix b/pkgs/by-name/em/emmy-lua-code-style/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  passthru.updateScript = nix-update-script {};
> +
> +  meta = {
> +    homepage = "https://github.com/CppCXY/EmmyLuaCodeStyle";
> +    changelog = "https://github.com/CppCXY/EmmyLuaCodeStyle/releases/tag/${self.version}";
> +    description = "fast, powerful, and feature-rich Lua formatting and checking tool.";
> +    mainProgram = "CodeFormat";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

question: Can this only be built on linux and darwin, or can we enable it for all unix platforms?

```suggestion
    platforms = lib.platforms.unix;
