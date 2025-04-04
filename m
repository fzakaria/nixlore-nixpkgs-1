From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.*: torch.distributed is now enabled on darwin too
Date: Fri, 04 Apr 2025 14:29:22 +0000
Message-ID: <395602.c2778897607@nixpkgs.nixlore.dev>
In-Reply-To: <395602@nixpkgs.nixlore.dev>
References: <395602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395602#issuecomment-2778897607
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`captum` failed because their test suite reuses the same port for distributed connectivity (we may need to patch that to allow to build it for multiple python versions at once).

`webdataset` fails with:
```
tests/webdataset/test_cache.py .....                                     [  3%]
tests/webdataset/test_compat.py ................................         [ 25%]
tests/webdataset/test_decode.py .                                        [ 26%]
tests/webdataset/test_filters.py ........................                [ 42%]
tests/webdataset/test_gopen.py .                                         [ 43%]
tests/webdataset/test_loaders.py .....                                   [ 46%]
tests/webdataset/test_mix.py ...                                         [ 48%]
tests/webdataset/test_obsolete.py sssssssss                              [ 55%]
tests/webdataset/test_shardlists.py ..............                       [ 64%]
tests/webdataset/test_shuffles.py ....                                   [ 67%]
tests/webdataset/test_utils.py ...                                       [ 69%]
tests/webdataset/test_writer.py .......                                  [ 74%]
tests/webdataset/test_yamlspecs.py sss                                   [ 76%]
tests/wids/test_wids.py ...F....................                         [ 93%]
tests/wids/test_wids_cleanup.py .                                        [ 93%]
tests/wids/test_wids_lru.py ......                                       [ 97%]
tests/wsds/test_wsds_datasets.py ...                                     [100%]

=================================== FAILURES ===================================
________________________________ TestGz.test_gz ________________________________

self = <test_wids.TestGz object at 0x13f4c1450>

    def test_gz(self):
        dataset = wids.ShardListDataset(
            [dict(url="testdata/testgz.tar", nsamples=1000)]
        )
        assert len(dataset) == 1000
>       sample = dataset[0]

tests/wids/test_wids.py:58: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
wids/wids.py:500: in __getitem__
    shard, inner_idx, desc = self.get_shard(index)
wids/wids.py:495: in get_shard
    shard = self.cache.get_shard(url)
wids/wids.py:302: in get_shard
    with download_and_open(url, local) as stream:
wids/wids_dl.py:128: in download_and_open
    with ULockFile(local + ".lock"):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <wids.wids_dl.ULockFile object at 0x13f2a91d0>

    def __enter__(self):
>       self.lockfile = open(self.lockfile_path, "w")
E       PermissionError: [Errno 13] Permission denied: '/tmp/_wids_cache/testdata%2Ftestgz.tar.lock'

wids/wids_dl.py:26: PermissionError
```
Not sure why it doesn't fail in hydra. (Yet.) Will take a look.
