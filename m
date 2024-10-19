From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-it-easy: init at 3.09
Date: Sat, 19 Oct 2024 21:49:49 +0000
Message-ID: <349841.rc1807486675@nixpkgs.nixlore.dev>
In-Reply-To: <349841.patch.d6cd2901a282@nixpkgs.nixlore.dev>
References: <349841@nixpkgs.nixlore.dev> <349841.patch.d6cd2901a282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349841#discussion_r1807486675
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/detect-it-easy/package.nix b/pkgs/by-name/de/detect-it-easy/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  meta = with lib; {
> +    description = " Program for determining types of files for Windows, Linux and MacOS.";
> +    mainProgram = "die";
> +    homepage = "https://github.com/horsicq/Detect-It-Easy";
> +    maintainers = with maintainers; [ ivyfanchiang ];
> +    platforms = platforms.linux;
> +    license = with licenses; [ mit ];

```suggestion
  meta = {
    description = " Program for determining types of files for Windows, Linux and MacOS.";
    mainProgram = "die";
    homepage = "https://github.com/horsicq/Detect-It-Easy";
    maintainers = with lib.maintainers; [ ivyfanchiang ];
    platforms = lib.platforms.linux;
    license = lib.licenses.mit;
```

Use of `with lib;` is discouraged, see #349756 for a reason ;)
