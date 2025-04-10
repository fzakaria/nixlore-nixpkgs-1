From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trojan-go: fix functionalities
Date: Thu, 10 Apr 2025 09:02:55 +0000
Message-ID: <395140.rc2036872800@nixpkgs.nixlore.dev>
In-Reply-To: <395140.rc2023682933@nixpkgs.nixlore.dev>
References: <395140@nixpkgs.nixlore.dev> <395140.rc2023682933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395140#discussion_r2036872800
X-GitHub-Login: Aleksanaa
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

This is input from derivation (evaluating a file in a derivation, that has to be built or fetched). Nixpkgs doesn't allow this because it adds extra complexity to eval process.
