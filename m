From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: replace unlicensed Apple emoji
Date: Sun, 25 Aug 2024 07:24:49 +0000
Message-ID: <337161.rc1730272966@nixpkgs.nixlore.dev>
In-Reply-To: <337161.patch.98648422e8a3@nixpkgs.nixlore.dev>
References: <337161@nixpkgs.nixlore.dev> <337161.patch.98648422e8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337161#discussion_r1730272966
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/copy-noto-emoji.py b/pkgs/applications/networking/instant-messengers/signal-desktop/copy-noto-emoji.py
> @@ -0,0 +1,115 @@
> [...]
> +                )
> +                continue
> +
> +            (
> +                emoji_data_out_path / f"{emoji_to_emoji_data_name(emoji)}.png"
> +            ).symlink_to(out_path / emoji)
> +
> +    print(out_path.relative_to(asar_root))

avoid introducing accidental globals:

```suggestion
def main() -> None:
    noto_png_path, asar_root = sys.argv[1:]
    noto_png_path = Path(noto_png_path)
    asar_root = Path(asar_root).absolute()

    out_path = asar_root / "images" / "nixpkgs-emoji"
    out_path.mkdir(parents=True)

    emoji_data_out_path = (
        asar_root
        / "node_modules"
        / "emoji-datasource-apple"
        / "img"
        / "apple"
        / "64"
    )
    emoji_data_out_path.mkdir(parents=True)

    jumbomoji_json_path = asar_root / "build" / "jumbomoji.json"
    with jumbomoji_json_path.open() as jumbomoji_json_file:
        jumbomoji_packs = json.load(jumbomoji_json_file)

    for signal_emoji_names in jumbomoji_packs.values():
        for signal_emoji_name in signal_emoji_names:
            emoji = signal_name_to_emoji(signal_emoji_name)

            try:
                shutil.copy(
                    noto_png_path / f"emoji_u{emoji_to_noto_name(emoji)}.png",
                    out_path / emoji,
                )
            except FileNotFoundError:
                print(
                    f"Missing Noto emoji: {emoji} {signal_emoji_name}",
                    file=sys.stderr,
                )
                continue

            (
                emoji_data_out_path / f"{emoji_to_emoji_data_name(emoji)}.png"
            ).symlink_to(out_path / emoji)

    print(out_path.relative_to(asar_root))

if __name__ == "__main__":
    main()
```
