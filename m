From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishu: fix broken symlink to libcurl.so
Date: Mon, 10 Feb 2025 07:44:22 +0000
Message-ID: <380267.rc1948531695@nixpkgs.nixlore.dev>
In-Reply-To: <380267.patch.669c6b62018d@nixpkgs.nixlore.dev>
References: <380267@nixpkgs.nixlore.dev> <380267.patch.669c6b62018d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380267#discussion_r1948531695
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
> @@ -204,7 +204,7 @@ stdenv.mkDerivation {
>      # and has many dependencies that are hard to satisfy
>      # e.g. openldap version 2.4
>      # so replace it with our own libcurl.so
> -    ln -sf ${curl}/lib/libcurl.so $out/opt/bytedance/feishu/libcurl.so
> +    ln -sf ${curl.out}/lib/libcurl.so $out/opt/bytedance/feishu/libcurl.so

According to https://github.com/NixOS/nixpkgs/pull/380267#issuecomment-2646746854, this line and the comment above should  be entirely removed.
