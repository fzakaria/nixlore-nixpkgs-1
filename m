From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 668->678
Date: Fri, 30 May 2025 20:51:59 +0000
Message-ID: <409382.c2923457944@nixpkgs.nixlore.dev>
In-Reply-To: <409382@nixpkgs.nixlore.dev>
References: <409382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409382#issuecomment-2923457944
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build Nixpkgs manual v2 stops due to some errors from pytest (checkPhase). There's some other stuff building at the same time but bs4 seems like the cause..

Error from Build Nixpkgs manual v2
```
2025-05-29T19:46:55.8881293Z error: builder for '/nix/store/ikryna5x54pjs3gxpfnlz269mhw9bcm5-python3.13-beautifulsoup4-4.13.4.drv' failed with exit code 1;
2025-05-29T19:46:55.8881863Z        last 25 log lines:
2025-05-29T19:46:55.8882168Z        > self = <bs4.tests.test_lxml.TestLXMLTreeBuilder object at 0xfffff4ad3890>
2025-05-29T19:46:55.8882601Z        > to_parse = '<p>foo&#10000000000000;bar</p>', compare_parsed_to = '<p>foobar</p>'
2025-05-29T19:46:55.8882904Z        >
2025-05-29T19:46:55.8883041Z        >     def assert_soup(
2025-05-29T19:46:55.8883330Z        >         self, to_parse: _IncomingMarkup, compare_parsed_to: Optional[str] = None
2025-05-29T19:46:55.8883640Z        >     ) -> None:
2025-05-29T19:46:55.8883878Z        >         """Parse some markup using Beautiful Soup and verify that
2025-05-29T19:46:55.8884165Z        >         the output markup is as expected.
2025-05-29T19:46:55.8884375Z        >         """
2025-05-29T19:46:55.8884551Z        >         builder = self.default_builder
2025-05-29T19:46:55.8884807Z        >         obj = BeautifulSoup(to_parse, builder=builder)
2025-05-29T19:46:55.8885060Z        >         if compare_parsed_to is None:
2025-05-29T19:46:55.8885316Z        >             assert isinstance(to_parse, str)
2025-05-29T19:46:55.8885563Z        >             compare_parsed_to = to_parse
2025-05-29T19:46:55.8885772Z        >     
2025-05-29T19:46:55.8885951Z        >         # Verify that the documents come out the same.
2025-05-29T19:46:55.8886253Z        > >       assert obj.decode() == self.document_for(compare_parsed_to)
2025-05-29T19:46:55.8886535Z        > E       AssertionError
2025-05-29T19:46:55.8886712Z        >
2025-05-29T19:46:55.8886868Z        > bs4/tests/__init__.py:131: AssertionError
2025-05-29T19:46:55.8887144Z        > =========================== short test summary info ============================
2025-05-29T19:46:55.8887604Z        > FAILED bs4/tests/test_lxml.py::TestLXMLTreeBuilder::test_real_xhtml_document - AssertionError
2025-05-29T19:46:55.8888513Z        > FAILED bs4/tests/test_lxml.py::TestLXMLTreeBuilder::test_processing_instruction - AssertionError
2025-05-29T19:46:55.8889076Z        > FAILED bs4/tests/test_lxml.py::TestLXMLTreeBuilder::test_out_of_range_entity - AssertionError
2025-05-29T19:46:55.8889930Z        > =================== 3 failed, 841 passed, 7 skipped in 5.86s ===================
2025-05-29T19:46:55.8890213Z        For full logs, run:
2025-05-29T19:46:55.8890576Z          nix log /nix/store/ikryna5x54pjs3gxpfnlz269mhw9bcm5-python3.13-beautifulsoup4-4.13.4.drv
2025-05-29T19:46:55.9063599Z error: 1 dependencies of derivation '/nix/store/r3xrvqhcvymjx69fkxl1c1si49s9pvbx-python3.13-furo-2024.8.6.drv' failed to build
2025-05-29T19:46:55.9111398Z error: 1 dependencies of derivation '/nix/store/6xyvnfv4ksdia2fqk34d5ji3kcm2g3kq-python3.13-aiohappyeyeballs-2.6.1.drv' failed to build
2025-05-29T19:47:00.7254674Z building '/nix/store/knc4pb6pcrrcp4n992qq6f93q9fi914l-python3.13-pynacl-1.5.0.drv'...
2025-05-29T19:47:00.7797682Z building '/nix/store/bf71zkg6n3iln1xnayzbiap8h4bh2nlm-python3.13-sphinx-issues-3.0.1.drv'...
2025-05-29T19:47:00.8576000Z error: 1 dependencies of derivation '/nix/store/28wn014cdinhbsk0vns4hmwap83ykdf9-python3-3.13.3-env.drv' failed to build
2025-05-29T19:47:00.9663578Z error: 1 dependencies of derivation '/nix/store/j2sdchx1w2yr0xng1yxac94x1bynv9wv-source-salted-pg660p0sc47g.drv' failed to build
2025-05-29T19:47:05.3438734Z error: build of '/nix/store/45zkqh8drlbnbg5zlxa0n1smw6ia9lnc-nixpkgs-manual.drv', '/nix/store/j2sdchx1w2yr0xng1yxac94x1bynv9wv-source-salted-pg660p0sc47g.drv', '/nix/store/lipmd138m7bgadg8b4j0jh95l3zrnqav-manual_check-nix-code-blocks.drv' failed
2025-05-29T19:47:05.4832393Z ##[error]Process completed with exit code 1.
```
