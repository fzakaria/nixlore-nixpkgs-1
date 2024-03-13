From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Wed, 13 Mar 2024 14:13:29 +0000
Message-ID: <293730.c1994503449@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#issuecomment-1994503449
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for packaging it! This is far more advanced than what I am capable of reviewing, but I hope by leaving a comment, I can encourage someone more qualified to take a look as well.

Thanks for your interests!

> Question: why do we need to isolate `wechat-uos-env` into a separate derivation?

No (special) technical reason, just because it is a temporary workaround. 

Currently, we mainly use fhs to put some files to make `WeChat` believe it runs on [UOS](https://www.chinauos.com/) and being licensed. These are in fact nothing to for `WeChat` itself works properly.

Leaving it in separate derivation may helps me remove that fhs env once `WeChat` neither detect OS type nor require licenses.

> What happens if we keep it within `wechat`?

It would be fine.
