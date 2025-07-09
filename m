From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 5.6.1 -> 5.7.0
Date: Wed, 09 Jul 2025 10:33:49 +0000
Message-ID: <423345.c3052119313@nixpkgs.nixlore.dev>
In-Reply-To: <423345@nixpkgs.nixlore.dev>
References: <423345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423345#issuecomment-3052119313
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cewler` broken on master.

```
error: builder for '/nix/store/1nr2iprim2qmp5nndnymbb5p1psvqv8s-python3.13-scrapy-2.12.0.drv' failed with exit code 1;
       last 25 log lines:
       >     return _UnsafeNoResource()
       >
       > tests/test_command_shell.py::ShellTest::test_request_replace
       >   /nix/store/lnxgjigf8w8x7n25j71h5b7f49kfsvv3-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/server.py:323: DeprecationWarning: twisted.web.resource._UnsafeErrorPage.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.errorPage instead, which properly escapes HTML. instead
       >     epage = resource._UnsafeErrorPage(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_base_url_with_restrict_xpaths - AssertionError: Lists differ: [] != [Link(url='http://otherdomain.com/base/...
       > FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_nofollow - AssertionError: Lists differ: [] != [Link(url='http://example.org/about.htm...
       > FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_restrict_xpaths_encoding - AssertionError: Lists differ: [] != [Link(url='http://example.org/about.htm...
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links_filter - twisted.trial.unittest.FailTest: 0 != 2
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links_generator - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_instance_method - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_instance_method_with_response - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_with_response - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_rule_without_link_extractor - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_process_request_cb_kwargs - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: process_request)...
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_async_callback - twisted.trial.unittest.FailTest: '[parse_async] status 200 (foo: None)' not...
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_async_generator_callback - twisted.trial.unittest.FailTest: '[parse_async_gen] status 200 (foo: None)'...
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_errback - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: None)' not in "s...
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_parse - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: None)' not in "s...
       > = 16 failed, 2831 passed, 311 skipped, 16 xfailed, 954 warnings in 106.53s (0:01:46) =
       For full logs, run:
         nix log /nix/store/1nr2iprim2qmp5nndnymbb5p1psvqv8s-python3.13-scrapy-2.12.0.drv

```
