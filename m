From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript: minimize package-lock.json
Date: Wed, 11 Jun 2025 04:58:10 +0000
Message-ID: <414404.rc2139191124@nixpkgs.nixlore.dev>
In-Reply-To: <414404.rc2138628858@nixpkgs.nixlore.dev>
References: <414404@nixpkgs.nixlore.dev> <414404.rc2138628858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414404#discussion_r2139191124
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/update.bash b/pkgs/by-name/ty/typescript/update.bash
> @@ -1,16 +1,18 @@
>  cd "$PKG_DIR"
>  
>  # Update lockfile
> +rm ./package-lock.json

Yes, the new updater always recreates `package-lock.json` from the latest `package.json` in the npmjs tarball. This specific file currently has no dependencies. While I hope TypeScript won't add runtime dependencies, that is an upstream decision.
I think recreating it from the latest `package.json` is a stable approach. Also, the file was temporarily removed for this PR's initialization process because keeping the old `package-lock.json` caused errors with `npm install --package-lock-only`.
