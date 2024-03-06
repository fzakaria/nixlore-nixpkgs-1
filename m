From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python311Packages.ratarmountcore: 0.6.0 -> 0.6.3
Date: Wed, 06 Mar 2024 15:44:47 +0000
Message-ID: <293224.c1981172977@nixpkgs.nixlore.dev>
In-Reply-To: <293224@nixpkgs.nixlore.dev>
References: <293224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293224#issuecomment-1981172977
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda

> `meta.platforms` can be removed
>
> `passthru.optional-dependencies` would be nice
>
> please update the commit message

What should I use for the commit message? It is the same message one the auto-update bot uses.

After the update to 0.6.3, some of the tests suddenly do not run correctly anymore. I get this error:
```
============================= test session starts ==============================
platform linux -- Python 3.11.8, pytest-7.4.4, pluggy-1.4.0
rootdir: /tmp/nix-build-python3.11-ratarmountcore-0.6.3.drv-0/ratarmount/core
collected 353 items                                                            

tests/test_AutoMountLayer.py .........                                   [  2%]
tests/test_BlockParallelReaders.py ...FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FF [ 13%]
F.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FF [ 33%]
F.FFF.FFF.FFF.FFF.FFF.FFF.....FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FF [ 53%]
F.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FFF.FF [ 74%]
F.FFF.FFF.FFF                                                            [ 77%]
tests/test_SQLiteBlobFile.py ..                                          [ 78%]
tests/test_SQLiteIndex.py .                                              [ 78%]
tests/test_SQLiteIndexedTar.py ..............................            [ 87%]
tests/test_StenciledFile.py .......................                      [ 93%]
tests/test_SubvolumesMountSource.py ....                                 [ 94%]
tests/test_UnionMountSource.py ....                                      [ 96%]
tests/test_compressions.py ....                                          [ 97%]
tests/test_factory.py ...                                                [ 98%]
tests/test_utils.py .......                                              [100%]

=================================== FAILURES ===================================
______________________ TestParallelXZReader.test_empty[2] ______________________

________ TestParallelZstdReader.test_small_multi_stream_block[7-7-1-3] _________

self = <test_BlockParallelReaders.TestParallelZstdReader object at 0x7f57fc6121d0>
parallelization = 3, streams = 1, blocksPerStream = 7, blockSize = 7
tmp_path = PosixPath('/tmp/nix-build-python3.11-ratarmountcore-0.6.3.drv-0/pytest-of-nixbld1/pytest-0/test_small_multi_stream_block_206')

    @pytest.mark.parametrize("streams", [1, 2, 7])
    @pytest.mark.parametrize("blocksPerStream", [1, 2, 7])
    @pytest.mark.parametrize("blockSize", [1, 2, 7])
    def test_small_multi_stream_block(self, parallelization, streams, blocksPerStream, blockSize, tmp_path):
        archivePath = os.path.join(str(tmp_path), 'test-archive.zst')
        self._createArchive(archivePath, streams, blocksPerStream, blockSize)
        for bufferSize in [1, 2, 100, 1024]:
>           self._testSequentialReading(archivePath, bufferSize, parallelization)

tests/test_BlockParallelReaders.py:282: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/test_BlockParallelReaders.py:225: in _testSequentialReading
    parallelData = parallelFile.read(bufferSize)
ratarmountcore/BlockParallelReaders.py:328: in read
    return super()._read(size, ParallelZstdReader._decodeBlock)
ratarmountcore/BlockParallelReaders.py:176: in _read
    pool = self._getPool()
ratarmountcore/BlockParallelReaders.py:81: in _getPool
    self._pool = multiprocessing.pool.Pool(self.parallelization, self.initWorker, self.initArgs)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/pool.py:215: in __init__
    self._repopulate_pool()
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/pool.py:306: in _repopulate_pool
    return self._repopulate_pool_static(self._ctx, self.Process,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/pool.py:329: in _repopulate_pool_static
    w.start()
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/process.py:121: in start
    self._popen = self._Popen(self)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/context.py:281: in _Popen
    return Popen(process_obj)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <multiprocessing.popen_fork.Popen object at 0x7f57faca4190>
process_obj = <ForkProcess name='ForkPoolWorker-173' parent=11480 initial daemon>

    def _launch(self, process_obj):
        code = 1
        parent_r, child_w = os.pipe()
        child_r, parent_w = os.pipe()
>       self.pid = os.fork()
E       OSError: [Errno 12] Cannot allocate memory

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/popen_fork.py:66: OSError
----------------------------- Captured stderr call -----------------------------
/tmp/nix-build-python3.11-ratarmountcore-0.6.3.drv-0/pytest-of-nixbld1/pytest-0/test_small_multi_stream_block_206/test-archive.zst.tmp :126.53%   (    49 B =>     62 B, /tmp/nix-build-python3.11-ratarmountcore-0.6.3.drv-0/pytest-of-nixbld1/pytest-0/test_small_multi_stream_block_206/test-archive.zst.tmp.zst) 
```
I searched around, and my guess is that for some reason the process has unusually large virtual memory, even if peak RSS is not large, and this breaks the fork call. I have no idea why. Running the tests outside of the Docker NixOS, it works completely fine, neither is virtual memory or RSS larger than 500 MiB.

Disabling that single test that uses Python multiprocessing with `disabledTestPaths = ["tests/test_BlockParallelReaders.py"];` works, but I fear that it will not pass review... I mean, I can also remove the test upstream so that I don't have to disable the test here ...

Actually, the tests in 0.6.2 run fine. And, by subsequently setting `rev = ` to various commits between v0.6.2 and v0.6.3, trying to build, copy-pasting the checksum shown in the failed built output, and trying to build again, I was able to find out that the tests broke with [this commit](https://github.com/mxmlnkn/ratarmount/commit/54381ad00c28ac4570d1977a3f157a2aaac2a710).

I then tried to push some changes to a new branch and test in the same manner by changing `rev =`, but suddenly I get an `illegal path references` error, and I have no idea why. I guess [this issue](https://github.com/NixOS/nix/issues/7150) is related, but I still don't know how to proceed from here. What I didn't yet try is to simply push to the master branch because I don't want to push untested commits there. But maybe it would fix the problem? That's the only remaining difference between this commit hash and the ones I tried to find the faulty commit.

My currently working derivation is:
```nix
{ lib
, buildPythonPackage
, fetchFromGitHub 
, pythonOlder
, pytestCheckHook
, indexed-bzip2
, indexed-gzip
, indexed-zstd
, python-xz
, setuptools
, rapidgzip
, rarfile
, zstandard     # Python bindings
, zstd          # System tool
}:

buildPythonPackage rec {
  pname = "ratarmountcore";
  version = "0.6.3";
  pyproject = true;

  disabled = pythonOlder "3.6";

  src = fetchFromGitHub {
    owner = "mxmlnkn";
    repo = "ratarmount";
    rev = "core-v${version}";
    hash = "sha256-2jG066BUkhyHRqRyFAucQRJrjXQNw2ccCxERKkltO3Y=";
    fetchSubmodules = true;
  };

  sourceRoot = "${src.name}/core";

  nativeBuildInputs = [ setuptools ];
  propagatedBuildInputs = [ indexed-gzip indexed-bzip2 indexed-zstd python-xz rapidgzip rarfile ];

  pythonImportsCheck = [ "ratarmountcore" ];

  nativeCheckInputs = [ pytestCheckHook zstandard zstd ];

  disabledTestPaths = [
    "tests/test_BlockParallelReaders.py"
  ];

  meta = with lib; {
    description = "Library for accessing archives by way of indexing";
    homepage = "https://github.com/mxmlnkn/ratarmount/tree/master/core";
    license = licenses.mit;
    maintainers = with lib.maintainers; [ mxmlnkn ];
  };
}
```
After changing the rev line to `rev = "23864e71d6861f56f1342a2031c749cf888d694a";` and removing the hash line, I get:
```
these 2 derivations will be built:
  /nix/store/9qpych3w4wjsglc1mqmp22mpbwphrx18-source.drv
  /nix/store/iyqfbak9jp1cxc9jm9zwiwq61pxrbd8s-python3.11-ratarmountcore-0.6.3.drv
building '/nix/store/9qpych3w4wjsglc1mqmp22mpbwphrx18-source.drv'...
exporting https://github.com/mxmlnkn/ratarmount.git (rev 23864e71d6861f56f1342a2031c749cf888d694a) into /nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source
Initialized empty Git repository in /nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source/.git/
remote: Enumerating objects: 642, done.
remote: Counting objects: 100% (642/642), done.
remote: Compressing objects: 100% (513/513), done.
remote: Total 642 (delta 88), reused 574 (delta 77), pack-reused 0
Receiving objects: 100% (642/642), 16.03 MiB | 7.24 MiB/s, done.
Resolving deltas: 100% (88/88), done.
From https://github.com/mxmlnkn/ratarmount
 * branch            fix-nix    -> FETCH_HEAD
 * [new branch]      fix-nix    -> origin/fix-nix
Switched to a new branch 'fetchgit'
removing `.git'...
error: illegal path references in fixed-output derivation '/nix/store/9qpych3w4wjsglc1mqmp22mpbwphrx18-source.drv'
error: 1 dependencies of derivation '/nix/store/iyqfbak9jp1cxc9jm9zwiwq61pxrbd8s-python3.11-ratarmountcore-0.6.3.drv' failed to build
```
`/nix/store/iyqfbak9jp1cxc9jm9zwiwq61pxrbd8s-python3.11-ratarmountcore-0.6.3.drv`
```python3
Derive(
    [("out"
      ,"/nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source"
      ,"r:sha256"
      ,"0000000000000000000000000000000000000000000000000000000000000000")]
    ,[("/nix/store/2jizaab43mxxvdjxm8grkdvryshqwacg-stdenv-linux.drv",["out"])
      ,("/nix/store/33849ky0jdcmh081j24hack4gp3ssl5n-git-minimal-2.43.1.drv",["out"])
      ,("/nix/store/dynj352jjy6921i1kpbdq7bp7mymm5p3-bash-5.2p26.drv",["out"])
      ,("/nix/store/q0gsaxdmrlky0xz38q9i8zvdwxfsqyxy-nss-cacert-3.98.drv"
      ,["out"])]
    ,["/nix/store/17r5yk8sjmp2i96hyyv321vx1dz36dw6-nix-prefetch-git"
      ,"/nix/store/qkmrvp7kijcp8ky6isxkmxxbbsljhxmg-builder.sh"]
      ,"x86_64-linux"
      ,"/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/bash"
    ,["-e","/nix/store/qkmrvp7kijcp8ky6isxkmxxbbsljhxmg-builder.sh"]
    ,[("GIT_SSL_CAINFO","/nix/store/w5m8gk2nymbybqx37qqf97y2myxjci9j-nss-cacert-3.98/etc/ssl/certs/ca-bundle.crt")
      ,("__structuredAttrs","")
      ,("buildInputs","")
      ,("builder","/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/bash")
      ,("cmakeFlags","")
      ,("configureFlags","")
      ,("deepClone","")
      ,("depsBuildBuild","")
      ,("depsBuildBuildPropagated","")
      ,("depsBuildTarget","")
      ,("depsBuildTargetPropagated","")
      ,("depsHostHost","")
      ,("depsHostHostPropagated","")
      ,("depsTargetTarget","")
      ,("depsTargetTargetPropagated","")
      ,("doCheck","")
      ,("doInstallCheck","")
      ,("fetchLFS","")
      ,("fetchSubmodules","1")
      ,("fetcher","/nix/store/17r5yk8sjmp2i96hyyv321vx1dz36dw6-nix-prefetch-git")
      ,("impureEnvVars","http_proxy https_proxy ftp_proxy all_proxy no_proxy GIT_PROXY_COMMAND NIX_GIT_SSL_CAINFO SOCKS_SERVER")
      ,("leaveDotGit","")
      ,("mesonFlags","")
      ,("name","source")
      ,("nativeBuildInputs","/nix/store/59yz442mni4yy7b7kznmdim06k1ql52l-git-minimal-2.43.1")
      ,("nonConeMode","")
      ,("out","/nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source")
      ,("outputHash","0000000000000000000000000000000000000000000000000000000000000000")
      ,("outputHashAlgo","sha256")
      ,("outputHashMode","recursive")
      ,("outputs","out")
      ,("patches","")
      ,("postFetch","")
      ,("preferLocalBuild","1")
      ,("propagatedBuildInputs","")
      ,("propagatedNativeBuildInputs","")
      ,("rev","23864e71d6861f56f1342a2031c749cf888d694a")
      ,("sparseCheckout","")
      ,("stdenv","/nix/store/8zzfhqpwghq0z8j4fwwdl5zy1aar0ap4-stdenv-linux")
      ,("strictDeps","")
      ,("system","x86_64-linux")
      ,("url","https://github.com/mxmlnkn/ratarmount.git")]
)
```
My Dockerfile for testing is:
```Dockerfile
FROM nixos/nix

RUN nix-channel --update

# Checkout the latest unstable branch to hopefully enable cached builds
# https://channels.nixos.org/nixpkgs-unstable/git-revision
RUN git clone --depth 1 https://github.com/NixOS/nixpkgs.git && cd nixpkgs && \
    git fetch --depth 1 origin bfa8b30043892dc2b660d403faa159bab7b65898 && \
    git checkout bfa8b30043892dc2b660d403faa159bab7b65898
# Set up Nixpkgs for cached builds
#RUN nix-env -iA cachix -f https://cachix.org/api/v1/install && cachix use nixpkgs
RUN nix-env -iA nixpkgs.vim nixpkgs.gnused nixpkgs.wget

CMD ["bash"]
```
I have no idea how to proceed from here.
