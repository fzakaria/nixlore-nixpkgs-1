From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Wed, 21 May 2025 15:28:26 +0000
Message-ID: <409458.rc2100587509@nixpkgs.nixlore.dev>
In-Reply-To: <409458.patch.ca6c875fc58d@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.patch.ca6c875fc58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r2100587509
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordfence-cli/library.patch b/pkgs/tools/security/wordfence-cli/library.patch
> @@ -0,0 +1,17 @@
> [...]
> ++        pathname = "@PCRE_OUT@/lib/libpcre.so"
> ++    elif name == "hs":
> ++        pathname = "@HS_OUT@/lib/libhs.so"
> ++    else:
> ++        pathname = find_library(name)
> +     if pathname is None:
> +         raise LibraryNotAvailableException()
> +     try:

Is there a better way to make python find the libraries?

- https://github.com/NixOS/nixpkgs/issues/7307
