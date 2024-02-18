From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Sun, 18 Feb 2024 14:44:24 +0000
Message-ID: <289684.rc1493781163@nixpkgs.nixlore.dev>
In-Reply-To: <289684.rc1493769474@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev> <289684.rc1493769474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#discussion_r1493781163
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/fetch-ua.py b/pkgs/applications/misc/calibre/fetch-ua.py
> @@ -0,0 +1,17 @@
> [...]
> +raw = download_from_calibre_server(
> +    'https://code.calibre-ebook.com/ua-popularity')
> +content = bz2.decompress(raw).decode('utf-8')
> +with open('ua-popularity.txt', 'w') as f:
> +    f.write(content)
> +    # to pass nixpkgs newline check
> +    f.write('\n')
> +subprocess.check_call(['rm', 'result'])

Done.
