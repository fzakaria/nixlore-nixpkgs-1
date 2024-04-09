From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Tue, 09 Apr 2024 04:15:56 +0000
Message-ID: <297294.rc1556857873@nixpkgs.nixlore.dev>
In-Reply-To: <297294.rc1556835137@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.rc1556835137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1556857873
X-GitHub-Login: genevieve-me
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

This is not the "main" CPM.cmake file, but a variation on their provided `get_cpm.cmake` script. However, I have still filed https://github.com/cpm-cmake/CPM.cmake/issues/554 and if they approve such a change I can also send a patch to ada-url to update their cmake file.
