From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] espanso: 2.1.8 -> 2.2-unstable-2024-05-14
Date: Sat, 18 May 2024 18:26:50 +0000
Message-ID: <311724.rc1605853846@nixpkgs.nixlore.dev>
In-Reply-To: <311724.rc1605693861@nixpkgs.nixlore.dev>
References: <311724@nixpkgs.nixlore.dev> <311724.rc1605693861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311724#discussion_r1605853846
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -108,47 +106,47 @@ rustPlatform.buildRustPackage rec {
> [...]
>    meta = with lib; {
>      description = "Cross-platform Text Expander written in Rust";
>      mainProgram = "espanso";
>      homepage = "https://espanso.org";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ kimat pyrox0 ];
> +    maintainers = with maintainers; [ kimat pyrox0 n8henrie ];
>      platforms = platforms.unix;

I currently see issues like this: 

```

cargo:warning=/nix/store/ck3awwmd2pca7cs50jbghcxfh32k1jc2-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:26:51: error: expected ';' after top level declarator
  cargo:warning=CSEXTERN CFStringRef kColorSyncGenericGrayProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);          /* com.apple.ColorSync.GenericGray  */
  cargo:warning=                                                  ^

…

cargo:warning=/nix/store/ck3awwmd2pca7cs50jbghcxfh32k1jc2-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
  cargo:warning=#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
  cargo:warning=                                                                    

```

Will mark it as broken if I don’t find a solution.
