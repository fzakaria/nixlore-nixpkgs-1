From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: beets
Date: Wed, 26 Feb 2025 21:20:29 +0000
Message-ID: <385389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385389
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

On `master`: `nix build .#beets`.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/291124949

### Relevant log output
```console
beets> =================================== FAILURES ===================================
beets> ___________________ EmbedartCliTest.test_accept_similar_art ____________________
beets> args = (<test.plugins.test_embedart.EmbedartCliTest testMethod=test_accept_similar_art>,)
beets> kwargs = {}
beets>     def wrapper(*args, **kwargs):
beets>         if not ArtResizer.shared.can_compare:
beets>             raise unittest.SkipTest("compare not available")
beets>         else:
beets> >           return test(*args, **kwargs)
beets> test/plugins/test_embedart.py:38:
beets> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
beets> self = <test.plugins.test_embedart.EmbedartCliTest testMethod=test_accept_similar_art>
beets>     @require_artresizer_compare
beets>     def test_accept_similar_art(self):
beets>         self._setup_data(self.abbey_similarpath)
beets>         album = self.add_album_fixture()
beets>         item = album.items()[0]
beets>         self.run_command("embedart", "-y", "-f", self.abbey_artpath)
beets>         config["embedart"]["compare_threshold"] = 20
beets>         self.run_command("embedart", "-y", "-f", self.abbey_similarpath)
beets>         mediafile = MediaFile(syspath(item.path))
beets>     
beets> >       assert (
beets>             mediafile.images[0].data == self.image_data
beets>         ), f"Image written is not {displayable_path(self.abbey_similarpath)}"
beets> E       AssertionError: Image written is not /build/source/test/rsrc/abbey-similar.jpg
beets> E       assert b'\xff\xd8\xf...8\x7f\xff\xd9' == b'\xff\xd8\xf...f\x00\xff\xd9'
beets> E         
beets> E         At index 13 diff: b'\x00' != b'\x01'
beets> E         Use -v to get more diff
beets> test/plugins/test_embedart.py:170: AssertionError
beets> ----------------------------- Captured stderr call -----------------------------
beets> Sending event: database_change
beets> Sending event: database_change
beets> Sending event: item_copied
beets> Sending event: database_change
beets> Sending event: database_change
beets> Sending event: database_change
beets> Sending event: database_change
beets> Sending event: database_change
beets> no user configuration found at /build/tmpqrpgb3_r/config.yaml
beets> data directory: /build/tmpqrpgb3_r
beets> plugin paths:
beets> Sending event: pluginload
beets> Parsed query: AndQuery([TrueQuery()])
beets> Parsed sort: NullSort()
beets> embedart: embedding /build/source/test/rsrc/abbey.jpg
beets> Sending event: write
beets> Sending event: after_write
beets> Sending event: cli_exit
beets> no user configuration found at /build/tmpqrpgb3_r/config.yaml
beets> data directory: /build/tmpqrpgb3_r
beets> plugin paths:
beets> Sending event: pluginload
beets> Parsed query: AndQuery([TrueQuery()])
beets> Parsed sort: NullSort()
beets> embedart: Extracting album art from: the artist - älbum - tïtle 0 to: /build/tmp4wfw_q48.jpg
beets> comparing images with pipeline ['convert', '/build/source/test/rsrc/abbey-similar.jpg', '/build/tmp4wfw_q48.jpg', '-colorspace', 'gray', 'MIFF:-'] | ['compare', '-define', 'phash:colorspaces=sRGB,HCLp', '-metric', 'PHASH', '-', 'null:']
beets> IM output is not a number: '773172 (11.7978)'
beets> embedart: Error while checking art similarity; skipping.
beets> Sending event: cli_exit
beets> ------------------------------ Captured log call -------------------------------
beets> DEBUG    beets:logging.py:112 Sending event: database_change
beets> DEBUG    beets:logging.py:112 Sending event: database_change
beets> DEBUG    beets:logging.py:112 Sending event: item_copied
beets> DEBUG    beets:logging.py:112 Sending event: database_change
beets> DEBUG    beets:logging.py:112 Sending event: database_change
beets> DEBUG    beets:logging.py:112 Sending event: database_change
beets> DEBUG    beets:logging.py:112 Sending event: database_change
beets> DEBUG    beets:logging.py:112 Sending event: database_change
beets> DEBUG    beets:logging.py:112 no user configuration found at /build/tmpqrpgb3_r/config.yaml
beets> DEBUG    beets:logging.py:112 data directory: /build/tmpqrpgb3_r
beets> DEBUG    beets:logging.py:112 plugin paths:
beets> DEBUG    beets:logging.py:112 Sending event: pluginload
beets> DEBUG    beets:logging.py:112 Parsed query: AndQuery([TrueQuery()])
beets> DEBUG    beets:logging.py:112 Parsed sort: NullSort()
beets> DEBUG    beets.embedart:logging.py:112 embedart: embedding /build/source/test/rsrc/abbey.jpg
beets> DEBUG    beets:logging.py:112 Sending event: write
beets> DEBUG    beets:logging.py:112 Sending event: after_write
beets> DEBUG    beets:logging.py:112 Sending event: cli_exit
beets> DEBUG    beets:logging.py:112 no user configuration found at /build/tmpqrpgb3_r/config.yaml
beets> DEBUG    beets:logging.py:112 data directory: /build/tmpqrpgb3_r
beets> DEBUG    beets:logging.py:112 plugin paths:
beets> DEBUG    beets:logging.py:112 Sending event: pluginload
beets> DEBUG    beets:logging.py:112 Parsed query: AndQuery([TrueQuery()])
beets> DEBUG    beets:logging.py:112 Parsed sort: NullSort()
beets> INFO     beets.embedart:logging.py:112 embedart: Extracting album art from: the artist - älbum - tïtle 0 to: /build/tmp4wfw_q48.jpg
beets> DEBUG    beets:logging.py:112 comparing images with pipeline ['convert', '/build/source/test/rsrc/abbey-similar.jpg', '/build/tmp4wfw_q48.jpg', '-colorspace', 'gray', 'MIFF:-'] | ['compare', '-define', 'phash:colorspaces=sRGB,HCLp', '-metric', 'PHASH', '-', 'null:']
beets> DEBUG    beets:logging.py:112 IM output is not a number: '773172 (11.7978)'
beets> WARNING  beets.embedart:logging.py:112 embedart: Error while checking art similarity; skipping.
beets> DEBUG    beets:logging.py:112 Sending event: cli_exit
beets> =============================== warnings summary ===============================
beets> ../../nix/store/8l924csv03hxmzqmlmka8n459ikcj3h3-python3.12-confuse-1.7.0/lib/python3.12/site-packages/confuse/util.py:126
beets>   /nix/store/8l924csv03hxmzqmlmka8n459ikcj3h3-python3.12-confuse-1.7.0/lib/python3.12/site-packages/confuse/util.py:126: DeprecationWarning: 'pkgutil.get_loader' is deprecated and slated for removal in Python 3.14; use importlib.util.find_spec() instead
beets>     loader = pkgutil.get_loader(name)
beets> ../../nix/store/g1h6pxi9qdrpbk4ppywrgsscnrv9v5k1-python3.12-mediafile-0.12.0/lib/python3.12/site-packages/mediafile.py:52
beets>   /nix/store/g1h6pxi9qdrpbk4ppywrgsscnrv9v5k1-python3.12-mediafile-0.12.0/lib/python3.12/site-packages/mediafile.py:52: DeprecationWarning: 'imghdr' is deprecated and slated for removal in Python 3.13
beets>     import imghdr
beets> test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command
beets>   /nix/store/h7hkz4r1lq58rsln9qyvgi3glan0jh5l-python3.12-librosa-0.10.2.post1/lib/python3.12/site-packages/librosa/core/intervals.py:15: DeprecationWarning: path is deprecated. Use files() instead. Refer to https://importlib-resources.readthedocs.io/en/latest/using.html#migrating-from-legacy for migration advice.
beets>     with resources.path("librosa.core", "intervals.msgpack") as imsgpack:
beets> test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command
beets>   /nix/store/d39jv6zbgyj3qh4cg0rgzkhfqp8dwq64-python3.12-audioread-3.0.1/lib/python3.12/site-packages/audioread/rawread.py:16: DeprecationWarning: 'aifc' is deprecated and slated for removal in Python 3.13
beets>     import aifc
beets> test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command
beets>   /nix/store/d39jv6zbgyj3qh4cg0rgzkhfqp8dwq64-python3.12-audioread-3.0.1/lib/python3.12/site-packages/audioread/rawread.py:17: DeprecationWarning: 'audioop' is deprecated and slated for removal in Python 3.13
beets>     import audioop
beets> test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command
beets>   /nix/store/d39jv6zbgyj3qh4cg0rgzkhfqp8dwq64-python3.12-audioread-3.0.1/lib/python3.12/site-packages/audioread/rawread.py:19: DeprecationWarning: 'sunau' is deprecated and slated for removal in Python 3.13
beets>     import sunau
beets> test/plugins/test_player.py: 69 warnings
beets>   /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=664) is multi-threaded, use of fork() may lead to deadlocks in the child.
beets>     self.pid = os.fork()
beets> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
beets> =========================== short test summary info ============================
beets> SKIPPED [1] test/conftest.py:12: INTEGRATION_TEST=1 required: test/plugins/test_lyrics.py::LyricsPluginSourcesTest::test_backend_sources_ok
beets> SKIPPED [1] test/conftest.py:12: INTEGRATION_TEST=1 required: test/plugins/test_lyrics.py::LyricsPluginSourcesTest::test_google_sources_ok
beets> SKIPPED [1] test/conftest.py:12: INTEGRATION_TEST=1 required: test/plugins/test_lyrics.py::TekstowoIntegrationTest::test_no_matching_results
beets> SKIPPED [1] test/conftest.py:12: INTEGRATION_TEST=1 required: test/plugins/test_lyrics.py::TekstowoIntegrationTest::test_normal
beets> SKIPPED [1] test/conftest.py:12: INTEGRATION_TEST=1 required: test/plugins/test_parentwork.py::ParentWorkIntegrationTest::test_direct_parent_work_real
beets> SKIPPED [1] test/conftest.py:12: INTEGRATION_TEST=1 required: test/plugins/test_parentwork.py::ParentWorkIntegrationTest::test_force_real
beets> SKIPPED [1] test/conftest.py:12: INTEGRATION_TEST=1 required: test/plugins/test_parentwork.py::ParentWorkIntegrationTest::test_no_force_real
beets> SKIPPED [1] test/conftest.py:12: INTEGRATION_TEST=1 required: test/plugins/test_parentwork.py::ParentWorkIntegrationTest::test_normal_case_real
beets> SKIPPED [1] test/plugins/test_player.py:941: Skipped
beets> SKIPPED [1] test/plugins/test_player.py:1131: Skipped
beets> SKIPPED [1] test/plugins/test_replaygain.py:201: r128 tags for opus not supported on backend command
beets> SKIPPED [1] test/plugins/test_replaygain.py:263: r128 tags for opus not supported on backend command
beets> SKIPPED [1] test/plugins/test_replaygain.py:299: r128 tags for opus not supported on backend command
beets> SKIPPED [1] test/plugins/test_thumbnails.py:263: GIO library not found
beets> SKIPPED [1] test/test_files.py:97: no reflink support for libdir
beets> SKIPPED [1] test/test_files.py:102: no reflink support for libdir
beets> SKIPPED [1] test/test_files.py:286: no reflink support for libdir
beets> SKIPPED [1] test/test_files.py:571: no reflink support for libdir
beets> SKIPPED [1] test/test_hidden.py:32: sys.platform is not darwin
beets> SKIPPED [1] test/test_hidden.py:49: sys.platform is not windows
beets> SKIPPED [2] test/test_importer.py:213: no reflink support for libdir
beets> SKIPPED [1] test/test_importer.py:269: unrar program not found
beets> SKIPPED [1] test/test_importer.py:269: Implement me!
beets> SKIPPED [1] test/test_importer.py:1192: write me
beets> SKIPPED [1] test/test_importer.py:1295: write me
beets> SKIPPED [1] test/test_library.py:476: unimplemented: #359
beets> SKIPPED [1] test/test_library.py:487: unimplemented: #359
beets> SKIPPED [1] test/test_m3ufile.py:119: win32
beets> SKIPPED [1] test/test_m3ufile.py:71: win32
beets> SKIPPED [1] test/test_ui.py:355: not yet implemented
beets> SKIPPED [1] test/test_ui.py:1401: bash-completion script not found
beets> SKIPPED [1] test/test_util.py:135: fs is case sensitive
beets> SKIPPED [1] test/test_util.py:94: unimplemented: #359
beets> XFAIL test/plugins/test_player.py::BPDControlTest::test_implements_control - reason:
beets> XFAIL test/plugins/test_player.py::BPDQueueTest::test_implements_queue - reason:
beets> XFAIL test/plugins/test_player.py::BPDDatabaseTest::test_implements_database - reason:
beets> XFAIL test/plugins/test_player.py::BPDMountsTest::test_implements_mounts - reason:
beets> XFAIL test/plugins/test_player.py::BPDStickerTest::test_implements_stickers - reason:
beets> XFAIL test/plugins/test_player.py::BPDPartitionTest::test_implements_partitions - reason:
beets> XFAIL test/plugins/test_player.py::BPDDeviceTest::test_implements_devices - reason:
beets> XFAIL test/plugins/test_player.py::BPDReflectionTest::test_implements_reflection - reason:
beets> XFAIL test/plugins/test_player.py::BPDPeersTest::test_implements_peers - reason:
beets> FAILED test/plugins/test_embedart.py::EmbedartCliTest::test_accept_similar_art - AssertionError: Image written is not /build/source/test/rsrc/abbey-similar.jpg
beets> = 1 failed, 1753 passed, 34 skipped, 9 xfailed, 75 warnings in 84.17s (0:01:24) =
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250216.aa5c4e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5zxjw8cc9dbnkfd490s7b2l60f9fn1sm-source`

### Notify maintainers

@aszlig
@doronbehar
@lovesegfault
@montchr
@pjones

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385389
