From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] decent-sampler: 1.10.0 -> 1.12.1
Date: Sun, 27 Oct 2024 15:32:00 +0000
Message-ID: <350026.rc1818125204@nixpkgs.nixlore.dev>
In-Reply-To: <350026.rc1818115786@nixpkgs.nixlore.dev>
References: <350026@nixpkgs.nixlore.dev> <350026.rc1818115786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350026#discussion_r1818125204
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -1,32 +1,36 @@
> [...]
>      inherit pname version;
>  
>      src = fetchzip {
>        # dropbox links: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa\
> -      url = "https://archive.org/download/decent-sampler-linux-static-download-mirror/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
> -      hash = "sha256-KYCf/F2/ziuXDHim4FPZQBARiSywvQDJBzKbHua+3SM=";
> +      urls = [
> +        "https://archive.org/download/decent-sampler-linux-static-download-mirror/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz"

> I think it'd be better to not rely on the internet archive at all and only use the upstream dropbox. The IA is not a CDN.

Ok many thanks. I'll drop the IA mirror entirely.
