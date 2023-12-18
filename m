From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Mon, 18 Dec 2023 19:53:37 +0000
Message-ID: <273773.rc1430586074@nixpkgs.nixlore.dev>
In-Reply-To: <273773.rc1430544020@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev> <273773.rc1430544020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#discussion_r1430586074
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/tests/manpage-urls.py b/doc/tests/manpage-urls.py
> @@ -0,0 +1,109 @@
> [...]
> +    with urls_path.open() as urls_file:
> +        urls = json.load(urls_file)
> +
> +    count = defaultdict(lambda: 0)
> +
> +    logger.info(f"Checking URLs from {urls_path}")
> +    async with aiohttp.ClientSession() as session:
> +        for status in asyncio.as_completed([

There's no limit to the number of tasks `asyncio.as_completed` will run concurrently, but `aiohttp`'s [default connector] has a default limit of 100 concurrent connections.

[default connector]: https://docs.aiohttp.org/en/stable/client_reference.html#aiohttp-client-reference-connectors
