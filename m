From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Sun, 13 Apr 2025 12:24:12 +0000
Message-ID: <397213.rc2041113627@nixpkgs.nixlore.dev>
In-Reply-To: <397213.patch.c31603e6447c@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev> <397213.patch.c31603e6447c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#discussion_r2041113627
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macpm/package.nix b/pkgs/by-name/ma/macpm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    homepage = "https://github.com/visualcjy/macpm";
> +    description = "Perf monitoring CLI tool for Apple Silicon; previously named 'asitop'";
> +    platforms = platforms.darwin;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      juliusrickert
> +      siriobalmelli
> +    ];

```suggestion
  meta = {
    homepage = "https://github.com/visualcjy/macpm";
    description = "Perf monitoring CLI tool for Apple Silicon; previously named 'asitop'";
    platforms = lib.platforms.darwin;
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      juliusrickert
      siriobalmelli
    ];
```
