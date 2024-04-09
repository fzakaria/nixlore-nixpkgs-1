From: "anonrig" <anonrig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Tue, 09 Apr 2024 03:51:15 +0000
Message-ID: <297294.rc1556835137@nixpkgs.nixlore.dev>
In-Reply-To: <297294.patch.9e0fe5df005b@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.patch.9e0fe5df005b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1556835137
X-GitHub-Login: anonrig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada-url/conditional-dl.patch b/pkgs/by-name/ad/ada-url/conditional-dl.patch
> @@ -0,0 +1,20 @@
> [...]
> + # Expand relative path. This is important if the provided path contains a tilde (~)
> + get_filename_component(CPM_DOWNLOAD_LOCATION ${CPM_DOWNLOAD_LOCATION} ABSOLUTE)
> + 
> +-file(DOWNLOAD
> +-     https://github.com/cpm-cmake/CPM.cmake/releases/download/v${CPM_DOWNLOAD_VERSION}/CPM.cmake
> +-     ${CPM_DOWNLOAD_LOCATION} EXPECTED_HASH SHA256=${CPM_HASH_SUM}
> +-)
> ++if(NOT (EXISTS ${CPM_DOWNLOAD_LOCATION}))

@lemire should we fix this on Ada?
