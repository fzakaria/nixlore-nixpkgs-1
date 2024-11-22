From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 11:33:55 +0000
Message-ID: <357946.rc1853774206@nixpkgs.nixlore.dev>
In-Reply-To: <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853774206
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase/update.sh b/pkgs/by-name/ph/phase/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +echo "Latest Phase CLI release: $VERSION"
> +
> +# Prepare x86 and arm64 targets for Linux and MacOS
> +ARCHS=(
> +"x86_64-linux:linux_amd64"
> +"x86_64-darwin:macos_amd64"
> +"aarch64-linux:linux_arm64"
> +"aarch64-darwin:macos_arm64"

You could probably make this an associative array
```suggestion
  "x86_64-linux:linux_amd64"
  "x86_64-darwin:macos_amd64"
  "aarch64-linux:linux_arm64"
  "aarch64-darwin:macos_arm64"
```
