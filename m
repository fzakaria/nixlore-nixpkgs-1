From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rclip: init at 1.7.6
Date: Sat, 02 Dec 2023 13:30:18 +0000
Message-ID: <270808.c1837149535@nixpkgs.nixlore.dev>
In-Reply-To: <270808@nixpkgs.nixlore.dev>
References: <270808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270808#issuecomment-1837149535
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to ofborg, the following four tests fail on aarch64-linux due to a segmentation fault.
```
FAILED webdataset/tests/test_loaders.py::test_webloader - RuntimeError: DataLoader worker (pid(s) 346) exited unexpectedly
FAILED webdataset/tests/test_loaders.py::test_webloader2 - RuntimeError: DataLoader worker (pid(s) 354) exited unexpectedly
FAILED webdataset/tests/test_loaders.py::test_webloader_repeat - RuntimeError: DataLoader worker (pid(s) 362) exited unexpectedly
FAILED webdataset/tests/test_loaders.py::test_webloader_unbatched - RuntimeError: DataLoader worker (pid(s) 370) exited unexpectedly
```

and the one test fails on darwin.
```
FAILED webdataset/tests/test_wids_dl.py::TestConcurrentDownloader::test_background_download - AttributeError: Can't pickle local object 'TestConcurrentDownloader.test_ba...
```

I think we need to disable these tests.
