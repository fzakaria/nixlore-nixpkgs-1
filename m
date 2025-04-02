From: "kiria-moe" <kiria-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trojan-go: fix functionalities
Date: Wed, 02 Apr 2025 11:19:28 +0000
Message-ID: <395140.rc2024620622@nixpkgs.nixlore.dev>
In-Reply-To: <395140.rc2023682933@nixpkgs.nixlore.dev>
References: <395140@nixpkgs.nixlore.dev> <395140.rc2023682933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395140#discussion_r2024620622
X-GitHub-Login: kiria-moe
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

I found https://discourse.nixos.org/t/keep-git-folder-in-when-fetching-a-git-repo/8590/2 and https://github.com/NixOS/nixpkgs/issues/8567 when I'm trying reproducing the same result in the github actions. These two threads said that `leaveDotGit=true` in `fetchgit` is not reproducible yet. It seems that we have to set the commit id to `v${version}` if that's what you meant.
