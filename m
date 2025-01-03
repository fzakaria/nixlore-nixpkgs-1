From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Fri, 03 Jan 2025 23:41:12 +0000
Message-ID: <369259.rc1902238426@nixpkgs.nixlore.dev>
In-Reply-To: <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1902238426
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -0,0 +1,16 @@
> +{ buildFHSEnv, umu-launcher-unwrapped }:
> +buildFHSEnv {
> +  # HACK: This has to be umu-run for the executable to be called that, but the
> +  # package attribute is still umu-launcher. Is there a better way?
> +  pname = "umu-run";

Looks like it requires changes to `buildFHSEnv`

I was looking for the implementation in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix, but I believe it's actually this line in `default.nix`:

https://github.com/NixOS/nixpkgs/blob/268aaf5836297d28d2a225e6c5ff737cdffabc73/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L52

Making `executableName` a de-structured function arg should solve this limitation.
