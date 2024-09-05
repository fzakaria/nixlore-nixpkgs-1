From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: borgbackup-1.2.6 on x86_64-darwin
Date: Thu, 05 Sep 2024 16:51:58 +0000
Message-ID: <267536.c2332211771@nixpkgs.nixlore.dev>
In-Reply-To: <267536@nixpkgs.nixlore.dev>
References: <267536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267536#issuecomment-2332211771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I just ran into this issue on 24.05 on x86_64-darwin. trying to compile borgmatic (which has borgbackup as dependency) results in these tests failing:

[`archiver.py::ArchiverTestCase::test_overwrite`](https://github.com/borgbackup/borg/blob/8b7cce3b7c30900df194a19e4ad7900856ed0689/src/borg/testsuite/archiver.py#L1566)
`archiver.py::RemoteArchiverTestCase::test_overwrite` (inherited from ArchiverTestCase)
[`archiver.py::RemoteArchiverTestCase::test_can_read_repo_even_if_nonce_is_deleted`](https://github.com/borgbackup/borg/blob/8b7cce3b7c30900df194a19e4ad7900856ed0689/src/borg/testsuite/archiver.py#L3804)

Another puzzling thing is that sometimes, `RemoteArchiverTestCase::test_overwrite` does not fail, so I end up with 2 failures instead of 3. This variation occurs without any modification, just rerunning the program.

The errors seem to be from some file operation which does not end up as expected. I am not familiar with the borg codebase so I don't know what this is or why it happens.

Here's the part of the logs that includes the failures:
```
=================================== FAILURES ===================================
_______________________ ArchiverTestCase.test_overwrite ________________________
[gw5] darwin -- Python 3.11.9 /nix/store/jlliafmjyfcfnzsy1z57zqzfak2c29lc-python3-3.11.9/bin/python3.11

self = <borg.testsuite.archiver.ArchiverTestCase testMethod=test_overwrite>

    def test_overwrite(self):
        self.create_regular_file('file1', size=1024 * 80)
        self.create_regular_file('dir2/file2', size=1024 * 80)
        self.cmd('init', '--encryption=repokey', self.repository_location)
        self.cmd('create', self.repository_location + '::test', 'input')
        # Overwriting regular files and directories should be supported
        os.mkdir('output/input')
        os.mkdir('output/input/file1')
        os.mkdir('output/input/dir2')
        with changedir('output'):
            self.cmd('extract', self.repository_location + '::test')
>       self.assert_dirs_equal('input', 'output/input')


self = <borg.testsuite.archiver.ArchiverTestCase testMethod=test_overwrite>

    def test_overwrite(self):
        self.create_regular_file('file1', size=1024 * 80)
        self.create_regular_file('dir2/file2', size=1024 * 80)
        self.cmd('init', '--encryption=repokey', self.repository_location)
        self.cmd('create', self.repository_location + '::test', 'input')
        # Overwriting regular files and directories should be supported
        os.mkdir('output/input')
        os.mkdir('output/input/file1')
        os.mkdir('output/input/dir2')
        with changedir('output'):
            self.cmd('extract', self.repository_location + '::test')
>       self.assert_dirs_equal('input', 'output/input')

/nix/store/bqdiwqnskmszm2bf0zwbz48yvd220y13-borgbackup-1.2.8/lib/python3.11/site-packages/borg/testsuite/archiver.py:1568: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/bqdiwqnskmszm2bf0zwbz48yvd220y13-borgbackup-1.2.8/lib/python3.11/site-packages/borg/testsuite/__init__.py:189: in assert_dirs_equal
    self._assert_dirs_equal_cmp(diff, **kwargs)
/nix/store/bqdiwqnskmszm2bf0zwbz48yvd220y13-borgbackup-1.2.8/lib/python3.11/site-packages/borg/testsuite/__init__.py:238: in _assert_dirs_equal_cmp
    self.assert_equal(d1, d2)
E   AssertionError: Lists differ: ['file1', '0o100600', 301, 30000, None, 1, 0, 1725552624204883000, {}] != ['file1', '0o100600', 301, 30000, None, 1, 0, 1725552624204882000, {}]
E   
E   First differing element 7:
E   1725552624204883000
E   1725552624204882000
E   
E   - ['file1', '0o100600', 301, 30000, None, 1, 0, 1725552624204883000, {}]
E   ?                                                              ^
E   
E   + ['file1', '0o100600', 301, 30000, None, 1, 0, 1725552624204882000, {}]
E   ?                                                              ^
______ RemoteArchiverTestCase.test_can_read_repo_even_if_nonce_is_deleted ______
[gw10] darwin -- Python 3.11.9 /nix/store/jlliafmjyfcfnzsy1z57zqzfak2c29lc-python3-3.11.9/bin/python3.11

self = <borg.testsuite.archiver.RemoteArchiverTestCase testMethod=test_can_read_repo_even_if_nonce_is_deleted>

    def test_can_read_repo_even_if_nonce_is_deleted(self):
        """Nonce is only used for encrypting new data.
    
        It should be possible to retrieve the data from an archive even if
        both the client and the server forget the nonce"""
        self.create_regular_file('file1', contents=b'Hello, borg')
        self.cmd('init', '--encryption=repokey', self.repository_location)
        self.cmd('create', self.repository_location + '::test', 'input')
        # Oops! We have removed the repo-side memory of the nonce!
        # See https://github.com/borgbackup/borg/issues/5858
        os.remove(os.path.join(self.repository_path, 'nonce'))
        # Oops! The client has lost the nonce too!
        os.remove(os.path.join(self.get_security_dir(), 'nonce'))
    
        # The repo should still be readable
        repo_info = self.cmd('info', self.repository_location)
        assert 'All archives:' in repo_info
        repo_list = self.cmd('list', self.repository_location)
        assert 'test' in repo_list
        # The archive should still be readable
        archive_info = self.cmd('info', self.repository_location + '::test')
        assert 'Archive name: test\n' in archive_info
        archive_list = self.cmd('list', self.repository_location + '::test')
        assert 'file1' in archive_list
        # Extracting the archive should work
        with changedir('output'):
            self.cmd('extract', self.repository_location + '::test')
>       self.assert_dirs_equal('input', 'output/input')

/nix/store/bqdiwqnskmszm2bf0zwbz48yvd220y13-borgbackup-1.2.8/lib/python3.11/site-packages/borg/testsuite/archiver.py:3752: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/bqdiwqnskmszm2bf0zwbz48yvd220y13-borgbackup-1.2.8/lib/python3.11/site-packages/borg/testsuite/__init__.py:189: in assert_dirs_equal
    self._assert_dirs_equal_cmp(diff, **kwargs)
/nix/store/bqdiwqnskmszm2bf0zwbz48yvd220y13-borgbackup-1.2.8/lib/python3.11/site-packages/borg/testsuite/__init__.py:238: in _assert_dirs_equal_cmp
    self.assert_equal(d1, d2)
E   AssertionError: Lists differ: ['file1', '0o100600', 301, 30000, None, 1, 0, 1725552709740378000, {}] != ['file1', '0o100600', 301, 30000, None, 1, 0, 1725552709740377000, {}]
E   
E   First differing element 7:
E   1725552709740378000
E   1725552709740377000
E   
E   - ['file1', '0o100600', 301, 30000, None, 1, 0, 1725552709740378000, {}]
E   ?                                                              ^
E   
E   + ['file1', '0o100600', 301, 30000, None, 1, 0, 1725552709740377000, {}]
E   ?
