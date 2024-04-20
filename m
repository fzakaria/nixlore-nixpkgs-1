From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg.*: update, add update script
Date: Sat, 20 Apr 2024 00:59:13 +0000
Message-ID: <293704.rc1573095375@nixpkgs.nixlore.dev>
In-Reply-To: <293704.patch.242a3a2f3070@nixpkgs.nixlore.dev>
References: <293704@nixpkgs.nixlore.dev> <293704.patch.242a3a2f3070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293704#discussion_r1573095375
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/update.py b/pkgs/servers/x11/xorg/update.py
> @@ -0,0 +1,116 @@
> [...]
> +
> +# luit
> +lurl = "https://invisible-mirror.net/archives/luit/"
> +r = requests.get(lurl)
> +soup = BeautifulSoup(r.text, "html.parser")
> +for a in soup.find_all("a"):
> +    href = a["href"]
> +    if href.endswith(".tgz"):

nitpick. would you mind using the `continue` statement?
```python
    if not href.endswith(".tgz"):
        continue
    pname, rem = href.rsplit("-", 1)  
```
