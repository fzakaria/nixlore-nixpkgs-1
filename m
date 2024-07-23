From: "Mange" <Mange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-emoji: 3.4.0 -> 3.4.1 + 4.0.0; rofi-emoji-wayland: init
Date: Tue, 23 Jul 2024 23:12:49 +0000
Message-ID: <329531.c2246455928@nixpkgs.nixlore.dev>
In-Reply-To: <329531@nixpkgs.nixlore.dev>
References: <329531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329531#issuecomment-2246455928
X-GitHub-Login: Mange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To help reviews, here's a way to test the packages!

```sh
nix-build -A rofi -A rofi-wayland -A rofi-emoji -A rofi-emoji-wayland
```

Now `result` will contain `rofi`, and `result-2` will contain `rofi-wayland`.

Run this command to test a combination:

```sh
./${ROFI}/bin/rofi -plugin-path ${PLUGIN}/lib/rofi -modi emoji -show emoji
# Example:
./result-2/bin/rofi -plugin-path result-4/lib/rofi -modi emoji -show emoji
```

| Rofi version                | Plugin version                    | Works or not           |
| --------------------------- | --------------------------------- | ---------------------- |
| `rofi` / `result`           | `rofi-emoji` / `result-3`         | :heavy_check_mark: Yes |
| `rofi` / `result`           | `rofi-emoji-wayland` / `result-4` | :x: No                 |
| `rofi-wayland` / `result-2` | `rofi-emoji` / `result-3`         | :x: No                 |
| `rofi-wayland` / `result-2` | `rofi-emoji-wayland` / `result-4` | :heavy_check_mark: Yes |
