From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Mon, 23 Jun 2025 14:05:47 +0000
Message-ID: <419116.rc2161724113@nixpkgs.nixlore.dev>
In-Reply-To: <419116.rc2161479205@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.rc2161479205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2161724113
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
> @@ -1,38 +1,136 @@
> [...]
> +  dotnetFlags = [ "-p:TargetFrameworks=net8.0" ];
> +
> +  enableParallelBuilding = false;
> +
> +  nativeBuildInputs = [
> +    git
> +    cmake
> +    gcc

WDYM by that? `gcc` is required to build `tlib` and should be in `nativeBuildInputs`...
