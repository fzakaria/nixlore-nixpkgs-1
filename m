From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg.*: update, add update script
Date: Sat, 20 Apr 2024 00:41:40 +0000
Message-ID: <293704.rc1573092348@nixpkgs.nixlore.dev>
In-Reply-To: <293704.patch.242a3a2f3070@nixpkgs.nixlore.dev>
References: <293704@nixpkgs.nixlore.dev> <293704.patch.242a3a2f3070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293704#discussion_r1573092348
X-GitHub-Login: marsam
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

I think [`str.endswith`](https://docs.python.org/3/library/stdtypes.html#str.endswith) accepts a tuple:
```suggestion
        if not href.endswith((".tar.bz2", ".tar.gz", ".tar.xz")):
```
