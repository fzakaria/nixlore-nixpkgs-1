From: "lemire" <lemire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Tue, 09 Apr 2024 04:08:26 +0000
Message-ID: <297294.rc1556851094@nixpkgs.nixlore.dev>
In-Reply-To: <297294.rc1556835137@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.rc1556835137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1556851094
X-GitHub-Login: lemire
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

CPM has regular releases and  [CPM.cmake](https://github.com/cpm-cmake/CPM.cmake/releases/tag/v0.39.0) has a recent update. I don't know if the latest release would solve the problem that this patch solves. If not, the proper action would be to submit a patch to CPM.

Modifying CPM.cmake ourselves is not a good idea. We should rely on releases.
