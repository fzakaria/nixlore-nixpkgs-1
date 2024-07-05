From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Fri, 05 Jul 2024 06:54:29 +0000
Message-ID: <323493.rc1666404161@nixpkgs.nixlore.dev>
In-Reply-To: <323493.rc1665300796@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.rc1665300796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1666404161
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -58,9 +63,11 @@
>            pnpm config set side-effects-cache false
>            # As we pin pnpm versions, we don't really care about updates
>            pnpm config set update-notifier false
> +          # Run any additional pnpm configuration commands that users provide.
> +          ${prePnpmInstall}

Another option would be to `runHook prePnpmInstall` here.
