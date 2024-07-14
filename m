From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos-rebuild: move $SSHOPTS declaration after fun definitions
Date: Sun, 14 Jul 2024 17:52:39 +0000
Message-ID: <326636.rc1677178120@nixpkgs.nixlore.dev>
In-Reply-To: <326636.r2176693825@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev> <326636.r2176693825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636#discussion_r1677178120
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -406,15 +416,6 @@ if [[ ! -z "$specialisation" && ! "$action" = switch && ! "$action" = test ]]; t
> [...]
> -if [[ ${#tmpDir} -ge 60 ]]; then
> -    # Very long tmp dirs lead to "too long for Unix domain socket"
> -    # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
> -    rmdir "$tmpDir"
> -    tmpDir=$(TMPDIR= mktemp -t -d nixos-rebuild.XXXXXX)
> -fi
> -
>  cleanup() {

This cleanup routine is connected to the tmpdir, and the ssh options. Could you move this too, so that it appears right after the tmpdir construction?
Otherwise the cleanup may not run for the code in between, and it'd be harder to see the connection.
