From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update-python-libraries: migrate git revs to tag
Date: Tue, 10 Dec 2024 18:35:06 +0000
Message-ID: <362222.rc1878630175@nixpkgs.nixlore.dev>
In-Reply-To: <362222.patch.8f2b01cb67cb@nixpkgs.nixlore.dev>
References: <362222@nixpkgs.nixlore.dev> <362222.patch.8f2b01cb67cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362222#discussion_r1878630175
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/update-python-libraries/update-python-libraries.py b/pkgs/by-name/up/update-python-libraries/update-python-libraries.py
> @@ -496,7 +496,7 @@ def _update_package(path, target):
>          else:
>              # forcefully rewrite rev, incase tagging conventions changed for a release
>              match = matches[0]
> -            text = text.replace(match, f'rev = "refs/tags/{prefix}${{version}}";')
> +            text = text.replace(match, f'tag = "{prefix}${{version}}";')

Seeing this now, we should unquote and then not interpolate the version, when the prefix is empty.
