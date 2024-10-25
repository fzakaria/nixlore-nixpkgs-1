From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Fri, 25 Oct 2024 08:15:27 +0000
Message-ID: <348253.c2437174714@nixpkgs.nixlore.dev>
In-Reply-To: <348253@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#issuecomment-2437174714
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading https://inkscape.org/doc/release_notes/1.4/Inkscape_1.4.html

Trying out the new extensions:

- [x] afdesign importer is broken, trying to import https://github.com/Nitwel/Immersive-Home/blob/cd2fe96a70e9a4f049571e68d341b10870fe4584/app/assets/design.afdesign gives  ModuleNotFoundError: No module named 'zstandard'
- [x] cgm appears to work http://www.agocg.ac.uk/train/cgm/examples/cgmindex.htm
- [x] [typst math](https://typst.app/docs/reference/math/): works with typst on `PATH`
- [ ] [binary dfx](https://gitlab.com/inkscape/extensions/-/raw/58632e9b0182c2713d9f467ff881107e4192c5e3/tests/data/io/Testdata%20-%202000%20-%20Binary.dxf) file fails on trying to decode it `UnicodeDecodeError: 'utf-8' codec can't decode byte 0xb0 in position 39: invalid start byte`
- [ ] [ASCII dfx](https://gitlab.com/inkscape/extensions/-/blob/58632e9b0182c2713d9f467ff881107e4192c5e3/tests/data/io/Testdata%20-%202004%20-%20ASCII.dxf) file fails with `UnicodeEncodeError: 'utf-8' codec can't encode characters in position 54-55: surrogates not allowed` (but it looks like it tis the same issue on 1.3)
