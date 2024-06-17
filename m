From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jetbrains: verify download urls
Date: Mon, 17 Jun 2024 06:36:53 +0000
Message-ID: <320186.rc1642253291@nixpkgs.nixlore.dev>
In-Reply-To: <320186.rc1642213974@nixpkgs.nixlore.dev>
References: <320186@nixpkgs.nixlore.dev> <320186.rc1642213974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320186#discussion_r1642253291
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/bin/update_bin.py b/pkgs/applications/editors/jetbrains/bin/update_bin.py
> @@ -57,6 +59,19 @@ def download_sha256(url):
> [...]
> +        s = ".".join(parts[0:k])
> +        url = template.format(version=version_or_build_number, versionMajorMinor=s)
> +        try:
> +            if urllib.request.urlopen(url).getcode() == 200:
> +                return url
> +        except HTTPError:
> +            pass
> +    return None

Yes, that makes sense. I am a casual Python user, too, and I was unaware of the `version` module. Thanks.
