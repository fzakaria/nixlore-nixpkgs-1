From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: set SSHOPTS earlier so that we resolve the correct hostname
Date: Tue, 12 Nov 2024 15:06:13 +0000
Message-ID: <354283.rc1838267587@nixpkgs.nixlore.dev>
In-Reply-To: <354283.patch.76d4d46b0c71@nixpkgs.nixlore.dev>
References: <354283@nixpkgs.nixlore.dev> <354283.patch.76d4d46b0c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354283#discussion_r1838267587
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -450,15 +461,6 @@ if [[ ! -z "$specialisation" && ! "$action" = switch && ! "$action" = test ]]; t
> [...]
> -if [[ ${#tmpDir} -ge 60 ]]; then
> -    # Very long tmp dirs lead to "too long for Unix domain socket"
> -    # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
> -    rmdir "$tmpDir"
> -    tmpDir=$(TMPDIR= mktemp -t -d nixos-rebuild.XXXXXX)
> -fi
> -
>  cleanup() {

this function and the trap below also should be moved up
