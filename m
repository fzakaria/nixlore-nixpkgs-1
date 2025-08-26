From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-panel-colorizer: fix presets not being listed
Date: Tue, 26 Aug 2025 23:34:36 +0000
Message-ID: <383192.rc2302386274@nixpkgs.nixlore.dev>
In-Reply-To: <383192.patch.4a642c12b1ec@nixpkgs.nixlore.dev>
References: <383192@nixpkgs.nixlore.dev> <383192.patch.4a642c12b1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383192#discussion_r2302386274
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [ kdePackages.plasma-desktop ];
> -
> +  propagatedUserEnvPkgs = [ glib ];

I see the only other instance of this pattern in nixpkgs is also authored by you. Could you explain why you opt to use this instead of suffixing the PATH with a wrapper?
