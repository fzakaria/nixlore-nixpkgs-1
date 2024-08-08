From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] home-assistant: 2024.7.4 -> 2024.8.0
Date: Thu, 08 Aug 2024 12:15:29 +0000
Message-ID: <333095.c2275675922@nixpkgs.nixlore.dev>
In-Reply-To: <333095@nixpkgs.nixlore.dev>
References: <333095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333095#issuecomment-2275675922
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we apply the patch from [aio-libs/aiohttp#8555 (comment)](https://github.com/aio-libs/aiohttp/issues/8555#issuecomment-2265227081) to unbreak [anova-wifi](https://github.com/Lash-L/anova_wifi/issues/58), [doorbirdpy](https://gitlab.com/klikini/doorbirdpy/-/issues/7), [foobot-async](https://github.com/reefab/foobot_async/issues/6), [pyfronius](https://github.com/nielstron/pyfronius/issues/18), and [pyoverkiz](https://github.com/iMicknl/python-overkiz-api/issues/1323)?

No, I don't think we should if upstream doesn't intend to merge it themselves. Instead, these packages need to use `async def` tests cases and `pytest-asyncio` or `pytest-aiohttp` when calling e.g. `ClientSession()`.

> The file [home-assistant/core@`2024.8.0`/homeassistant/bootstrap.py#L142](https://github.com/home-assistant/core/blob/2024.8.0/homeassistant/bootstrap.py?rgh-link-date=2024-08-08T12%3A10%3A37Z#L142) specifies some integrations we might want to always add the dependencies for. What do you think? I'm coming across this because of messages like
> 
> ```
> WARNING  MainThread aiohttp_fast_zlib:__init__.py:39 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
> ```

This only defines ordering. If you want isal, then you need to enable the component as usual: https://www.home-assistant.io/integrations/isal.
