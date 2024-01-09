From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: init at 4.2.1
Date: Tue, 09 Jan 2024 00:36:19 +0000
Message-ID: <277646.rc1445511103@nixpkgs.nixlore.dev>
In-Reply-To: <277646.patch.5369d84405a1@nixpkgs.nixlore.dev>
References: <277646@nixpkgs.nixlore.dev> <277646.patch.5369d84405a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277646#discussion_r1445511103
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  meta = {
> +    description = "Multipurpose standalone and web-based DICOM viewer with a highly modular architecture";
> +    homepage = "https://weasis.org";
> +    # Using changelog from releases as it is more accurate
> +    changelog = "https://github.com/nroduit/Weasis/releases/tag/v${version}";
> +    license = with lib.licenses; [ asl20 epl20 ];
> +    maintainers = [ lib.maintainers.wolfangaukang ];
> +    platforms = [ "x86_64-linux" ];

Why do you map multiple platforms (`linux`, `macos`, `windows`) and archs (`x86_64`, `aarch64`, `arm`) at the start of this derivation,  to only support `x86_64-linux`?

In this case, it is better to just support just `x86_64-linux`. If someone later wants to support the other platforms they can add support for it later.
