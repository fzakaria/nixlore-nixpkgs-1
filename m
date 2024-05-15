From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_VST2_plugins_from_nixpkgs_can=E2=80=99t_be_opened_in_Ardour?=
Date: Wed, 15 May 2024 18:46:05 +0000
Message-ID: <310307.c2113227521@nixpkgs.nixlore.dev>
In-Reply-To: <310307@nixpkgs.nixlore.dev>
References: <310307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310307#issuecomment-2113227521
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect `lsp-plugins-vst2-1.2.14.so` is not actually a plugin, but a shared library used by the plugins in the same directory like `art-delay-stereo.so` which loads fine for me:
```
[Info]: Scanning: /nix/store/58lj12n2j39ahdr3n7sswlxmcvca2gz1-lsp-plugins-1.2.14/lib/vst/lsp-plugins/art-delay-stereo.so
[Info]: Found Plugin: 'rbbk' Artistic Delay Stereo
[Info]: Saved VST2 plugin cache to /home/alex/.cache/ardour8/vst/b76d29277e0879774f1436e3c55f0fccdd08cb04-x64.v2i
```

Are you sure the actual plugins are affected?
![screenshot of the plugin browser showing lots of VST2 plugins](https://github.com/NixOS/nixpkgs/assets/49982580/63945e30-6e43-4e39-86ea-a17ba8646bcd)
