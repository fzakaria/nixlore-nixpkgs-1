From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wired: init at 0.10.6
Date: Mon, 21 Oct 2024 16:10:46 +0000
Message-ID: <350270.rc1809108308@nixpkgs.nixlore.dev>
In-Reply-To: <350270.r2382587891@nixpkgs.nixlore.dev>
References: <350270@nixpkgs.nixlore.dev> <350270.r2382587891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350270#discussion_r1809108308
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wired-notify/package.nix b/pkgs/by-name/wi/wired-notify/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Lightweight notification daemon written in Rust";
> +    homepage = "https://github.com/Toqozz/wired-notify";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fccapria ];
> +    platforms = platforms.all;
> +    badPlatforms = platforms.darwin;

```suggestion
  meta = {
    description = "Lightweight notification daemon written in Rust";
    homepage = "https://github.com/Toqozz/wired-notify";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ fccapria ];
    platforms = lib.platforms.all;
    badPlatforms = lib.platforms.darwin;
```

Use of `with lib;` is discouraged.
