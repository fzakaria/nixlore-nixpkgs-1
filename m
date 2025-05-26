From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Mon, 26 May 2025 07:03:40 +0000
Message-ID: <403417.rc2106693041@nixpkgs.nixlore.dev>
In-Reply-To: <403417.rc2074237771@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev> <403417.rc2074237771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#discussion_r2106693041
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/korrect/package.nix b/pkgs/by-name/ko/korrect/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  # TODO updatescript
> +  meta = {
> +    description = "Kubectl version managing shim that invokes the correct kubectl version";
> +    homepage = "https://gitlab.com/cromulentbanana/korrect";
> +    license = lib.licenses.mit;
> +    # kubectl downloads don't work on x86_64-darwin yet, still investigating with upstream
> +    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
> +    maintainers = [ lib.maintainers.dwt ];

There will be a warning of you don't set it. And `lib.getExe` doesn't work.
