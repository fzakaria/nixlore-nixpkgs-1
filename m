From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: replace unlicensed Apple emoji
Date: Sun, 25 Aug 2024 07:25:45 +0000
Message-ID: <337161.rc1730273161@nixpkgs.nixlore.dev>
In-Reply-To: <337161.patch.98648422e8a3@nixpkgs.nixlore.dev>
References: <337161@nixpkgs.nixlore.dev> <337161.patch.98648422e8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337161#discussion_r1730273161
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/copy-noto-emoji.py b/pkgs/applications/networking/instant-messengers/signal-desktop/copy-noto-emoji.py
> @@ -0,0 +1,115 @@
> [...]
> +    hex_bytes = zip(signal_emoji_name[::2], signal_emoji_name[1::2])
> +    emoji_utf_16_be = bytes(
> +        int("".join(hex_pair), 16) for hex_pair in hex_bytes
> +    )
> +    return emoji_utf_16_be.decode("utf-16-be")
> +
> +
> +def emoji_to_noto_name(emoji):

```suggestion
def emoji_to_noto_name(emoji: str) -> str:
```
