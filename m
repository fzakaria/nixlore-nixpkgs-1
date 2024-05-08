From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Wed, 08 May 2024 19:21:31 +0000
Message-ID: <310158.rc1594524764@nixpkgs.nixlore.dev>
In-Reply-To: <310158.patch.57bf7a089624@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev> <310158.patch.57bf7a089624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#discussion_r1594524764
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    platforms = platforms.linux;
> +    description = "A small utility for tracing execve{,at} and pre-exec behavior";
> +    mainProgram = "tracexec";
> +    homepage = "https://github.com/kxxt/tracexec";
> +    license = with licenses; [ gpl2 ];
> +    maintainers = with maintainers; [ nh2 ];

```suggestion
  meta = {
    description = "A small utility for tracing execve{,at} and pre-exec behavior";
    homepage = "https://github.com/kxxt/tracexec";
    license = with lib.licenses; [ gpl2 ];
    mainProgram = "tracexec";
    maintainers = with lib.maintainers; [ nh2 ];
    platforms = platforms.linux;
```
- Using `with` is discouraged, please take a look at https://nix.dev/guides/best-practices#with-scopes and https://github.com/NixOS/nixpkgs/pull/293767
- Order alphabetically
