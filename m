From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Wed, 09 Apr 2025 09:42:06 +0000
Message-ID: <397316.rc2034962932@nixpkgs.nixlore.dev>
In-Reply-To: <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2034962932
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,19 @@
>  let
> 
>    cfg = config.services.postsrsd;
> +  runtimeDirectoryName = "postsrsd";
> +  runtimeDirectory = "/run/postsrsd";
> +  # <<< TODO: follow RFC 42, need a libconfuse format first >>>

I'm not sure if we already have `pkg.formats` support for `libconfuse`. I've asked about that here: https://discourse.nixos.org/t/is-there-a-way-to-use-pkgs-formats-with-libconfuse/62836.

I'm happy to try to add libconfuse support for `pkgs.formats`, but I'd like to get feedback on this PR before spending time doing that.
