From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ouch: disable unrar by default
Date: Mon, 23 Jun 2025 11:11:08 +0000
Message-ID: <415776.rc2161347042@nixpkgs.nixlore.dev>
In-Reply-To: <415776.rc2139820499@nixpkgs.nixlore.dev>
References: <415776@nixpkgs.nixlore.dev> <415776.rc2139820499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415776#discussion_r2161347042
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
> @@ -57,7 +71,7 @@ rustPlatform.buildRustPackage rec {
>      description = "Command-line utility for easily compressing and decompressing files and directories";
>      homepage = "https://github.com/ouch-org/ouch";
>      changelog = "https://github.com/ouch-org/ouch/blob/${version}/CHANGELOG.md";
> -    license = lib.licenses.mit;
> +    license = with lib.licenses; [ mit ] ++ lib.optionals enableUnfree [ unfree ];

I just didn't see the notification.

In the unrar license text https://fedoraproject.org/wiki/Licensing:Unrar it mentions distribution is "allowed" but point 5 and 6 are messy.

> 5. Installing and using the UnRAR utility signifies acceptance of
these terms and conditions of the license.

Having the UnRAR binary (or maybe even files) on your machine is relevant. It may be unenforceable but best to be safe than sorry.

> 6. If you don't agree with terms of the license you must remove
UnRAR files from your storage devices and cease to use the
utility.

Here explicitly refers to files rather than just "utility" and says to remove all files.

It's for these reasons I don't consider this safe to be `unfreeRedistributable` and I'd disagree with the license value set on the nixpkgs `unrar` package.

If someone opts-in to the licensing for unrar then they can have the files, but I don't think the nixos cache or build servers should really be compiling and serving it IMO.
Worst case it's a bit of time to compile stuff.
