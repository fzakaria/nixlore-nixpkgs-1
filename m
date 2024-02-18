From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Sun, 18 Feb 2024 13:41:30 +0000
Message-ID: <289684.rc1493769474@nixpkgs.nixlore.dev>
In-Reply-To: <289684.patch.a64ac407786b@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev> <289684.patch.a64ac407786b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#discussion_r1493769474
X-GitHub-Login: bryango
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

Can this be made into a `passthru.updateScript` in the future? See: https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript
