From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libnvidia-container: 1.16.2 -> 1.17.2; cleanup
Date: Fri, 20 Dec 2024 15:54:17 +0000
Message-ID: <366855.rc1894103278@nixpkgs.nixlore.dev>
In-Reply-To: <366855.patch.487998d73a0e@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev> <366855.patch.487998d73a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855#discussion_r1894103278
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
> @@ -14,44 +14,51 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "NVIDIA";
> +      repo = "nvidia-modprobe";
> +      rev = modprobeVersion;
> +      sha256 = "sha256-iBRMkvOXacs/llTtvc/ZC5i/q9gc8lMuUHxMbu8A+Kg=";
> +    };
> +    patches = [
> +      (substituteAll {

Use `replaceVars` here? https://github.com/NixOS/nixpkgs/issues/237216
