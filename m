From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Tue, 06 May 2025 17:02:53 +0000
Message-ID: <403417.rc2075914844@nixpkgs.nixlore.dev>
In-Reply-To: <403417.rc2074237771@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev> <403417.rc2074237771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#discussion_r2075914844
X-GitHub-Login: dwt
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

I was under the impression that this is the default and therefore not necessary? Is ist still good practice to set even if the fallback to `pname` yields the correct result?
