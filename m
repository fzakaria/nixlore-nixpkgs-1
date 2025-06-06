From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] az-pim-cli: fix version command, don't use emulator for shell completions
Date: Fri, 06 Jun 2025 05:59:28 +0000
Message-ID: <414070.rc2131560358@nixpkgs.nixlore.dev>
In-Reply-To: <414070.patch.c0ac87829fad@nixpkgs.nixlore.dev>
References: <414070@nixpkgs.nixlore.dev> <414070.patch.c0ac87829fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414070#discussion_r2131560358
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/az-pim-cli/version-build-info.patch b/pkgs/by-name/az/az-pim-cli/version-build-info.patch
> @@ -0,0 +1,25 @@
> [...]
> +@@ -31,8 +31,8 @@ type BuildInfo struct {
> + }
> +
> + func (b BuildInfo) String() string {
> +-	return fmt.Sprintf("az-pim-cli version %s (built with %s from %s on %s)",
> +-		b.Version, b.GoVersion, b.Commit, b.Date)
> ++    return fmt.Sprintf("az-pim-cli version %s (built with %s)",
> ++		b.Version, b.GoVersion)

Go version currently prints unknown, should we either inject it via ldflags too or drop it here?
