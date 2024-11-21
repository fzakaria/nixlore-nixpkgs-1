From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Thu, 21 Nov 2024 15:54:55 +0000
Message-ID: <354543.rc1852403584@nixpkgs.nixlore.dev>
In-Reply-To: <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1852403584
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/update.py b/pkgs/data/fonts/nerd-fonts/update.py
> @@ -0,0 +1,44 @@
> [...]
> +with ureq.urlopen(SHA256_URL_TEMPLATE.format(tag)) as r:
> +    sha256 = r.read().decode("utf-8")
> +hashes = [ (lambda x: {"filename": x[1], "hash": converthash(x[0])})(item.split()) for item in sha256.splitlines() ]
> +with open(HASHES_FILENAME, "w") as f:
> +    print(json.dumps(hashes, indent=2), file=f)
> +
> +with open(RELEASE_INFO_FILENAME, "w") as f:
> +    print(json.dumps(release_info, indent=2), file=f)

This file too, has way too much information. I think that only the latest tag info is needed here.
