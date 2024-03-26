From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Tue, 26 Mar 2024 16:04:30 +0000
Message-ID: <299088.rc1539562282@nixpkgs.nixlore.dev>
In-Reply-To: <299088.patch.9e16c5453bf4@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev> <299088.patch.9e16c5453bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#discussion_r1539562282
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
>    };
>  
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];

unrelated patch on which I was working, which is what led me down this rabbit hole to begin with ("I fixed the lib names; why aren't they automatically picked up by my final build?"). I've left it here because it's benign, but it's unrelated to the rest of the PR.
