From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maple-mono: 6.4 -> 7.0
Date: Mon, 17 Mar 2025 19:13:52 +0000
Message-ID: <390400.rc1999456080@nixpkgs.nixlore.dev>
In-Reply-To: <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
References: <390400@nixpkgs.nixlore.dev> <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390400#discussion_r1999456080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/maple-font/update.py b/pkgs/data/fonts/maple-font/update.py
> @@ -0,0 +1,55 @@
> [...]
> +    sha256_pattern = re.compile(r"^[a-fA-F0-9]{64}$")
> +    for asset in assets:
> +        if not asset['name'].endswith('.sha256'):
> +            continue
> +        download_url = asset['browser_download_url']
> +        content_response = requests.get(download_url)
> +        if content_response.status_code != 200:
> +            print(f"Warning: Failed to download {asset['name']}, skipping")

Shouldn't this be a hard error?
