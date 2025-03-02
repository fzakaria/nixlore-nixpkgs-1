From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.11] matrix-synapse: split into multiple packages in by-name
Date: Sun, 02 Mar 2025 11:22:29 +0000
Message-ID: <383989.rc1976603054@nixpkgs.nixlore.dev>
In-Reply-To: <383989.patch.98f196794e55@nixpkgs.nixlore.dev>
References: <383989@nixpkgs.nixlore.dev> <383989.patch.98f196794e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383989#discussion_r1976603054
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -770,6 +770,10 @@ mapAliases {
>    mathematica11 = throw "mathematica11 has been removed as it was obsolete, broken, and depended on OpenCV 2"; # Added 2024-08-20
>    matrique = throw "'matrique' has been renamed to/replaced by 'spectral'"; # Converted to throw 2024-10-17
>    matrix-sliding-sync = throw "matrix-sliding-sync has been removed as matrix-synapse 114.0 and later covers its functionality"; # Added 2024-10-20
> +  matrix-synapse-tools = recurseIntoAttrs {
> +    rust-synapse-state-compress = lib.warnOnInstantiate "`matrix-synapse-tools.rust-synapse-compress-state` has been renamed to `rust-synapse-compress-state`" rust-synapse-state-compress;
> +    synadm = lib.warnOnInstantiate "`matrix-synapse-tools.synadm` has been renamed to `synadm`" synadm;

fyi `warnOnInstantiate` doesn't exist on 24.11: took care of this in #386355.
