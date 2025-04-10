From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Thu, 10 Apr 2025 20:35:05 +0000
Message-ID: <397316.rc2038276791@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2034962932@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2034962932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2038276791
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

Thanks. My preference would be to get (some version of) this PR merged up, and then follow up later with proper RFC 42 support (which is blocked by adding libconfuse support to `pkgs.format`).

@abbradar, how would you like me to proceed here?
