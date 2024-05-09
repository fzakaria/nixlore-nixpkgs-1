From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terramate-bin: init at 0.8.3
Date: Thu, 09 May 2024 17:27:36 +0000
Message-ID: <293256.rc1595758544@nixpkgs.nixlore.dev>
In-Reply-To: <293256.patch.883dd23ab0eb@nixpkgs.nixlore.dev>
References: <293256@nixpkgs.nixlore.dev> <293256.patch.883dd23ab0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293256#discussion_r1595758544
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terramate-bin/package.nix b/pkgs/by-name/te/terramate-bin/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  meta = with lib; {
> +    description = "Adds code generation, stacks, orchestration, change detection, data sharing and more to Terraform";
> +    homepage = "https://github.com/terramate-io/terramate";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ asininemonkey ];
> +    mainProgram = "terramate";
> +    platforms = [ "aarch64-darwin" "aarch64-linux" "i686-linux" "x86_64-darwin" "x86_64-linux" ];

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
