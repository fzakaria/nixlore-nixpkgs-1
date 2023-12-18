From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Mon, 18 Dec 2023 19:03:45 +0000
Message-ID: <273773.rc1430544020@nixpkgs.nixlore.dev>
In-Reply-To: <273773.patch.38e912eaa389@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev> <273773.patch.38e912eaa389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#discussion_r1430544020
X-GitHub-Login: Mic92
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

Is there an upper bound on how many concurrent connections this will fire at once?
