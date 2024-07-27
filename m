From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pysrt: drop nose dependency
Date: Sat, 27 Jul 2024 20:12:30 +0000
Message-ID: <330441.r2203229751@nixpkgs.nixlore.dev>
In-Reply-To: <330441@nixpkgs.nixlore.dev>
References: <330441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330441#pullrequestreview-2203229751
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Uh, spoke too soon.
```
=================================== FAILURES ===================================
______________________________ TestSlice.test_at _______________________________

self = <tests.test_srtfile.TestSlice testMethod=test_at>

    def test_at(self):
>       self.assertEquals(len(self.file.at((0, 0, 31, 0))), 1)
E       AttributeError: 'TestSlice' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?

tests/test_srtfile.py:120: AttributeError
_________________________ TestText.test_multiple_item __________________________

self = <tests.test_srtfile.TestText testMethod=test_multiple_item>

    def test_multiple_item(self):
        srt_file = SubRipFile([
            SubRipItem(1, {'seconds': 0}, {'seconds': 3}, 'Hello'),
            SubRipItem(1, {'seconds': 1}, {'seconds': 2}, 'World !')
        ])
>       self.assertEquals(srt_file.text, 'Hello\nWorld !')
E       AttributeError: 'TestText' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?

tests/test_srtfile.py:147: AttributeError
__________________________ TestText.test_single_item ___________________________

self = <tests.test_srtfile.TestText testMethod=test_single_item>

    def test_single_item(self):
        srt_file = SubRipFile([
            SubRipItem(1, {'seconds': 1}, {'seconds': 2}, 'Hello')
        ])
>       self.assertEquals(srt_file.text, 'Hello')
E       AttributeError: 'TestText' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?

tests/test_srtfile.py:140: AttributeError
_____________________ TestIntegration.test_missing_indexes _____________________

self = <tests.test_srtfile.TestIntegration testMethod=test_missing_indexes>

    def test_missing_indexes(self):
        items = pysrt.open(os.path.join(self.base_path, 'no-indexes.srt'))
>       self.assertEquals(len(items), 7)
E       AttributeError: 'TestIntegration' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?

tests/test_srtfile.py:254: AttributeError
________________ TestSerialAndParsing.test_junk_after_timestamp ________________

self = <tests.test_srtitem.TestSerialAndParsing testMethod=test_junk_after_timestamp>

    def test_junk_after_timestamp(self):
        item = SubRipItem.from_string(self.junk_after_timestamp)
>       self.assertEquals(item, self.item)
E       AttributeError: 'TestSerialAndParsing' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?

tests/test_srtitem.py:210: AttributeError
______________________ TestSerialAndParsing.test_no_index ______________________

self = <tests.test_srtitem.TestSerialAndParsing testMethod=test_no_index>

    def test_no_index(self):
        item = SubRipItem.from_string(self.no_index)
>       self.assertEquals(item.index, None)
E       AttributeError: 'TestSerialAndParsing' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?

tests/test_srtitem.py:205: AttributeError
____________________ TestSerialAndParsing.test_string_index ____________________

self = <tests.test_srtitem.TestSerialAndParsing testMethod=test_string_index>

    def test_string_index(self):
        item = SubRipItem.from_string(self.string_index)
>       self.assertEquals(item.index, 'foo')
E       AttributeError: 'TestSerialAndParsing' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?

tests/test_srtitem.py:200: AttributeError
=========================== short test summary info ============================
FAILED tests/test_srtfile.py::TestSlice::test_at - AttributeError: 'TestSlice' object has no attribute 'assertEquals'. Did you...
FAILED tests/test_srtfile.py::TestText::test_multiple_item - AttributeError: 'TestText' object has no attribute 'assertEquals'. Did you ...
FAILED tests/test_srtfile.py::TestText::test_single_item - AttributeError: 'TestText' object has no attribute 'assertEquals'. Did you ...
FAILED tests/test_srtfile.py::TestIntegration::test_missing_indexes - AttributeError: 'TestIntegration' object has no attribute 'assertEquals'. D...
FAILED tests/test_srtitem.py::TestSerialAndParsing::test_junk_after_timestamp - AttributeError: 'TestSerialAndParsing' object has no attribute 'assertEqual...
FAILED tests/test_srtitem.py::TestSerialAndParsing::test_no_index - AttributeError: 'TestSerialAndParsing' object has no attribute 'assertEqual...
FAILED tests/test_srtitem.py::TestSerialAndParsing::test_string_index - AttributeError: 'TestSerialAndParsing' object has no attribute 'assertEqual...
========================= 7 failed, 68 passed in 0.45s =========================
```
