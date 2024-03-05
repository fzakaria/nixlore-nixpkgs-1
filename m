From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mediafile: 0.10.1 -> 0.12.0
Date: Tue, 05 Mar 2024 21:33:54 +0000
Message-ID: <291184.c1979673630@nixpkgs.nixlore.dev>
In-Reply-To: <291184@nixpkgs.nixlore.dev>
References: <291184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291184#issuecomment-1979673630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks beets tests
```
beets> ________________________ ZeroPluginTest.test_album_art _________________________
beets>
beets> self = <test.test_zero.ZeroPluginTest testMethod=test_album_art>
beets>
beets>     def test_album_art(self):
beets>         self.config['zero']['fields'] = ['images']
beets>
beets>         path = self.create_mediafile_fixture(images=['jpg'])
beets>         item = Item.from_path(path)
beets>
beets>         self.load_plugins('zero')
beets>         item.write()
beets>
beets>         mf = MediaFile(syspath(path))
beets> >       self.assertEqual(0, len(mf.images))
beets> E       TypeError: object of type 'NoneType' has no len()
beets>
beets> test/test_zero.py:106: TypeError
```
