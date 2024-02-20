From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Tue, 20 Feb 2024 07:32:43 +0000
Message-ID: <289664.rc1495353248@nixpkgs.nixlore.dev>
In-Reply-To: <289664.rc1493832179@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.rc1493832179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1495353248
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    hash = "sha256-DutsgMlYBITzD65Zbq1OlbmY20RogogN57flGn9x06c=";
> +  };
> +
> +  sourceRoot = "${src.name}/gitbutler-ui";
> +
> +  # The package.json must use spaces instead of upstream's tabs to pass Nixpkgs
> +  # CI.
> +  # To generate the Yarn lockfile, run `yarn install`.

I couldn't find that in my searching, thanks!
It doesn't work, though. Something to do with the way [`tauri-plugin-store-api` is listed](https://github.com/gitbutlerapp/gitbutler/blob/release/0.10.11/pnpm-lock.yaml#L218) is causing issues that `yarn install` seems to avoid.

When manually fixing up the Git dependencies, I encountered further errors such as `@esbuild/linux-x64` not being found at build time.
