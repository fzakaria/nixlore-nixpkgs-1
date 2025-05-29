From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-aitum-multistream: init at 1.0.7
Date: Thu, 29 May 2025 15:11:11 +0000
Message-ID: <408767.rc2114174792@nixpkgs.nixlore.dev>
In-Reply-To: <408767.rc2110666114@nixpkgs.nixlore.dev>
References: <408767@nixpkgs.nixlore.dev> <408767.rc2110666114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408767#discussion_r2114174792
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "obs-aitum-multistream";
> +    tag = version;
> +    hash = "sha256-TqddyTBRWLyfwYi9I0nQE8Z19YL2RwkZqUwi7F9XpwQ=";
> +  };
> +
> +  # Fix FTBFS with Qt >= 6.8
> +  prePatch = ''
> +    sed -i 's/find_qt(COMPONENTS Widgets Core)/find_package(Qt6 REQUIRED COMPONENTS Core Widgets)/' CMakeLists.txt

I've pushed an update with the recommended change.
