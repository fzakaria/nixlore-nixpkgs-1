From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.packagesFromDirectoryRecursive: refactor (v2)
Date: Thu, 12 Dec 2024 18:05:29 +0000
Message-ID: <361424.rc1882655626@nixpkgs.nixlore.dev>
In-Reply-To: <361424.rc1879975642@nixpkgs.nixlore.dev>
References: <361424@nixpkgs.nixlore.dev> <361424.rc1879975642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361424#discussion_r1882655626
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -361,51 +364,28 @@ in
> [...]
> +      inherit (lib.path) append;
> +      defaultPath = append directory "package.nix";
>      in
> -    packagesFromDirectory directory;
> +    if pathIsRegularFile defaultPath then
> +      # if `${directory}/package.nix` exists, call it directly
> +      callPackage defaultPath {}
> +    else lib.concatMapAttrs (name: type:

That implies pretty silly things about the (C++) implementation, and seems like a very-premature optimization, especially considering that the filesystem access should be much slower

... but I'm not opposed to doing it either (as well as for `lib.removeSuffix`)  :sweat_smile:
