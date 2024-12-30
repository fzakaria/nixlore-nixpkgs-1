From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Mon, 30 Dec 2024 21:27:31 +0000
Message-ID: <369415.c2565933760@nixpkgs.nixlore.dev>
In-Reply-To: <369415@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#issuecomment-2565933760
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dprint requires the `.wasm` at the end. if not, it is asking for a checksum along with the file path eg. `/nix/store/63fgj93wdnkav6nn266cvg5yy899ccr3-g-plane-pretty_graphql-0.2.1@aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa...`

```console
$ nix build -f default.nix dprint-plugins --print-out-paths --no-link
/nix/store/63fgj93wdnkav6nn266cvg5yy899ccr3-g-plane-pretty_graphql-0.2.1.wasm
/nix/store/091iqd1y4rs0ma8q3h601b5wjwdzd3ml-dprint-plugin-jupyter-0.1.5.wasm
/nix/store/6ps6p7jrpkhfsqdljhbln6x7lpq0mqf3-dprint-plugin-biome-0.7.1.wasm
/nix/store/9kvjnc47sd1hcrs1fy8sb11lijk2rs8j-dprint-plugin-toml-0.6.3.wasm
/nix/store/1zjqlkb8rzp1gpx66n3n310jpc9isg8l-dprint-plugin-json-0.19.4.wasm
/nix/store/bwrzsr7kb2rwggpysxi9vl0h1qkz3v7h-g-plane-markup_fmt-0.18.0.wasm
/nix/store/g2niwwr2ygpdkkzsijfj33napxzakgs9-dprint-plugin-markdown-0.17.8.wasm
/nix/store/i2ngikhn7zlayjbh4fn6ibfpg49ghr4p-g-plane-pretty_yaml-0.5.0.wasm
/nix/store/gsc5xd8vylrnvnsvr71rq8b6qbvdilh0-dprint-plugin-dockerfile-0.3.2.wasm
/nix/store/0h56sj4kmyxl6vb4ahfw21fn8cpc63dd-g-plane-malva-0.11.1.wasm
/nix/store/ygkhhlpl0yxf2jymnkcpksblzpfnlxzp-dprint-plugin-typescript-0.93.3.wasm
/nix/store/j5aqsds6bjywx9fsknfak6wzg89cclg0-dprint-plugin-ruff-0.3.9.wasm
```
