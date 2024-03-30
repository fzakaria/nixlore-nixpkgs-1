From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pwvucontrol
Date: Sat, 30 Mar 2024 15:11:38 +0000
Message-ID: <299976.c2028101501@nixpkgs.nixlore.dev>
In-Reply-To: <299976@nixpkgs.nixlore.dev>
References: <299976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299976#issuecomment-2028101501
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's probably related to the wireplumber update to 0.5.0. Pwvucontrol in nixpkgs is out of date, so I built the latest master branch from their repo manually and it still failed to compile.

```console
  The system library `wireplumber-0.4` required by crate `wireplumber-sys` was not found.
  The file `wireplumber-0.4.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH_FOR_TARGET contains the following:
      - /nix/store/jj89brz1yhzc64lkwcgv6f7qll13jjv5-gtk4-4.12.5-dev/lib/pkgconfig
      - /nix/store/fpn5fjysjlllm2j4hk3yx7vr064m6lyv-cairo-1.18.0-dev/lib/pkgconfig
      - /nix/store/39hr2fzdxa4l77vl1k7h1wbb1iir2y92-fontconfig-2.15.0-dev/lib/pkgconfig
      - /nix/store/4ndywwxb09cr0dan563jq0s1m933b34h-freetype-2.13.2-dev/lib/pkgconfig
      - /nix/store/6gbq1krsayq346c7lccn2lbpv74ljqwz-zlib-1.3.1-dev/lib/pkgconfig
      - /nix/store/afpmkssdi4j4354v2xngc4iqr8fvdlgy-bzip2-1.0.8-dev/lib/pkgconfig
      - /nix/store/mg0d0qpsqnvjrb2g08cpsr5wc5mibgrj-brotli-1.1.0-dev/lib/pkgconfig
      - /nix/store/bm6sw1h5f7ddy8qjmwzs3wbqppdqglkx-libpng-apng-1.6.43-dev/lib/pkgconfig
      - /nix/store/aldmf9w7jiss99b93dfndd1nsb9s5qn7-pixman-0.43.4/lib/pkgconfig
      - /nix/store/4faf1z4b3g67y7c9hq9zmlq2h0qg88gi-libXext-1.3.6-dev/lib/pkgconfig
      - /nix/store/67n916xpbam6vvwq4wbls5y0lz005wkq-xorgproto-2023.2/share/pkgconfig
      - /nix/store/0h2l5d8rbhdcs4hmimdjjy4dnxf2bjwg-libXau-1.0.11-dev/lib/pkgconfig
      - /nix/store/akb7bpy6qm8s4hgfx6r8d64mhzm6qwzb-libXrender-0.9.11-dev/lib/pkgconfig
      - /nix/store/c122xiygvrcrp90d4hb1fhmx499c89ha-libX11-1.8.7-dev/lib/pkgconfig
      - /nix/store/1fwln3g31q97kj79q6jsa337dwld11dc-libxcb-1.16-dev/lib/pkgconfig
      - /nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/lib/pkgconfig
      - /nix/store/0ysih9086ryzavixvdnprzzsp22ysrpa-libffi-3.4.6-dev/lib/pkgconfig
      - /nix/store/62rk1lcryki539590a8pj9pysp6awvs7-gdk-pixbuf-2.42.10-dev/lib/pkgconfig
      - /nix/store/2rwl36fgg4vqxx4nh345ks4fn9fzafd4-libtiff-4.6.0-dev/lib/pkgconfig
      - /nix/store/6lfbv2p3abhxswg4vh0h1jwrsxmn78bk-libdeflate-1.19/lib/pkgconfig
      - /nix/store/xksns72v3b0g736bz9yfwgxx1wf2501l-libjpeg-turbo-3.0.2-dev/lib/pkgconfig
      - /nix/store/xcmzy20fnvnp4i9qksp33bj24x2fw0r2-xz-5.6.1-dev/lib/pkgconfig
      - /nix/store/kasclbqy0z6619ygvh2169i7ix511da7-graphene-1.10.8-dev/lib/pkgconfig
      - /nix/store/6d6kbxpkdy3yhks07hg6rihyg4aw9bbk-pango-1.51.0-dev/lib/pkgconfig
      - /nix/store/x4qm5fbzchx752fs6sn7h4csx66jr619-harfbuzz-8.3.0-dev/lib/pkgconfig
      - /nix/store/dzpw4hs48xb8lrn6zx9sjf1yb980yfgi-graphite2-1.3.14-dev/lib/pkgconfig
      - /nix/store/467zndmbypjznf7ryvfxs5wb2ag1r5fg-libXft-2.3.8-dev/lib/pkgconfig
      - /nix/store/1902apvlsax7sr5mk3sfji3m0dwb3zva-wayland-1.22.0-dev/lib/pkgconfig
      - /nix/store/zi4yi7s1idx5pqrp9mh7ap30s6nrkzwa-wayland-1.22.0-bin/lib/pkgconfig
      - /nix/store/dww77ywm1zj2q2h2l2xifr40fgsk1k7y-gsettings-desktop-schemas-45.0/share/pkgconfig
      - /nix/store/rp3spl5xxp9y8x6k9z4gb0fc70naa2l1-librsvg-2.57.1-dev/lib/pkgconfig
      - /nix/store/xg930hrhcns0dp39q227dsq6n9wdfm54-libadwaita-1.4.4-dev/lib/pkgconfig
      - /nix/store/grv7769da006da7szp4xnry9vb3zvny4-pipewire-1.0.4-dev/lib/pkgconfig
      - /nix/store/9cfjqfcq0q1yqd2zzyaqiwa27is811lb-wireplumber-0.5.0-dev/lib/pkgconfig

  HINT: you may need to install a package such as wireplumber-0.4, wireplumber-0.4-dev or wireplumber-0.4-devel.

warning: build failed, waiting for other jobs to finish...
FAILED: src/pwvucontrol
/nix/store/43dnc4h7x0p8ybaq38aaxkhy722kzrx2-coreutils-9.4/bin/env CARGO_HOME=/home/aly/pwvucontrol/builder/cargo-home CODEGEN_BUILD_DIR=/home/aly/pwvucontrol/builder/src /nix/store/lpkynwgxadmdbqqf69n5lgmiqdancxq9-cargo-1.76.0/bin/cargo build --manifest-path /home/aly/pwvucontrol/Cargo.toml --target-dir /home/aly/pwvucontrol/builder/src --release && cp src/release/pwvucontrol src/pwvucontrol
ninja: build stopped: subcommand failed.
```

In that case, this looks like an upstream problem with pwvucontrol or the `wireplumber-sys` crate they're using having a hard requirement for an out-of-date version of wireplumber.
