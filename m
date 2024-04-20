From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg.*: update, add update script
Date: Sat, 20 Apr 2024 03:24:59 +0000
Message-ID: <293704.rc1573129858@nixpkgs.nixlore.dev>
In-Reply-To: <293704.rc1573092348@nixpkgs.nixlore.dev>
References: <293704@nixpkgs.nixlore.dev> <293704.rc1573092348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293704#discussion_r1573129858
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/update.py b/pkgs/servers/x11/xorg/update.py
> @@ -0,0 +1,116 @@
> [...]
> +    soup = BeautifulSoup(r.text, "html.parser")
> +    for a in soup.table.find_all("a"):
> +        href = a["href"]
> +        if (
> +            not href.endswith(".tar.bz2")
> +            and not href.endswith(".tar.gz")
> +            and not href.endswith(".tar.xz")
> +        ):

Ah nice thanks #til
