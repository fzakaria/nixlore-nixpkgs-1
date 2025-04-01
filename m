From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trojan-go: fix functionalities
Date: Tue, 01 Apr 2025 21:11:02 +0000
Message-ID: <395140.rc2023682933@nixpkgs.nixlore.dev>
In-Reply-To: <395140.patch.2694e87a3a61@nixpkgs.nixlore.dev>
References: <395140@nixpkgs.nixlore.dev> <395140.patch.2694e87a3a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395140#discussion_r2023682933
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
> @@ -14,11 +14,28 @@ buildGoModule rec {
> [...]
>  
>    vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
>  
> +  ldflags = [
> +    "-X github.com/p4gefau1t/trojan-go/constant.Version=v${version}"
> +    "-X github.com/p4gefau1t/trojan-go/constant.Commit=${
> +      lib.commitIdFromGitRepo ((builtins.toString src) + "/.git")
> +    }"

Mayb edo that this way instead? https://github.com/NixOS/nixpkgs/pull/395123/files#diff-bafbf7a2bbcd2a91f28be483736e45fa796c666ac6dfa2035eb667879dc43347R34
