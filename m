From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:12:14 +0000
Message-ID: <296581.rc1527464155@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.0aaf0ebea125@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.0aaf0ebea125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527464155
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/update.py b/pkgs/os-specific/bsd/freebsd/update.py
> @@ -0,0 +1,178 @@
> [...]
> +        and tag.text.lower() == "supported freebsd releases"
> +    )
> +    table = header.find_next("table")
> +    df = pandas.read_html(io.StringIO(table.prettify()))[0]
> +    return list(df["Branch"])
> +
> +
> +def query_version(repo: git.Repo):

```suggestion
def query_version(repo: git.Repo) -> dict[str, Any]:
```
