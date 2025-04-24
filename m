From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Thu, 24 Apr 2025 21:53:16 +0000
Message-ID: <397316.rc2059294986@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2034962932@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2034962932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2059294986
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

I'm going to mark this resolved.

I have done some research on what it would take to add proper `pgks.formats` support for libconfuse, and it's... nontrivial. I've filed https://github.com/NixOS/nixpkgs/issues/401565 with details about what I've learned. I'll keep pushing on it in the background, but I'm now convinced we should merge this PR as is, and follow up with more flexible configuration in the future.
