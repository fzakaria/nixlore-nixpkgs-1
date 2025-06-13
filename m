From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_packet:_0.4.0_=E2=86=92_0.5.1?=
Date: Fri, 13 Jun 2025 08:00:14 +0000
Message-ID: <416076.c2969454308@nixpkgs.nixlore.dev>
In-Reply-To: <416076@nixpkgs.nixlore.dev>
References: <416076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416076#issuecomment-2969454308
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's exactly what my code suggestion does:
```
    substituteInPlace $out/share/packet/plugins/packet_nautilus.py \
      --replace-fail 'locale_dirs: List[Path | None] = [None]' \
                'locale_dirs: List[Path | None] = [Path("'"$out"'/share/locale"), None]'
```
Adds the local dir path on build
