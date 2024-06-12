From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Wed, 12 Jun 2024 07:36:35 +0000
Message-ID: <318101.rc1635970322@nixpkgs.nixlore.dev>
In-Reply-To: <318101.rc1633292339@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.rc1633292339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1635970322
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +  meta = {
> +    description = "Git client for simultaneous branches on top of your existing workflow";
> +    homepage = "https://gitbutler.com";
> +    changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${version}";
> +    mainProgram = "git-butler";
> +    license = lib.licenses.fsl11Mit;
> +    maintainers = with lib.maintainers; [ getchoo ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

the lack of `with lib.platforms;` here was intentional, as applying this diff results in `lib.platforms.darwin` being overshadowed by the top level `darwin` argument

![image](https://github.com/NixOS/nixpkgs/assets/48872998/b48fc7a4-cd76-4dce-a384-f9972f919a24)
