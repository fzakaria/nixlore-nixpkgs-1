From: "emollier" <emollier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Failure: `biopython`
Date: Fri, 08 Mar 2024 21:52:42 +0000
Message-ID: <292138.c1986471478@nixpkgs.nixlore.dev>
In-Reply-To: <292138@nixpkgs.nixlore.dev>
References: <292138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292138#issuecomment-1986471478
X-GitHub-Login: emollier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I tracked this issue down to a libexpat.so.1 upgrade from 2.5.0 to 2.6.1 from Debian testing to sid.  [Debian CI] suggests this could also cause regression in Python tests.  Is this consistent with what you observe on Nix?

If so, I strongly believe the root cause of the Biopython issue is ingrained in a bad interaction between the newer expat version and the Python interpreter, notably:
```
2510s ======================================================================
2510s FAIL: test_simple_xml (test.test_xml_etree.XMLPullParserTest.test_simple_xml) (chunk_size=1)
2510s ----------------------------------------------------------------------
2510s Traceback (most recent call last):
2510s   File "/usr/lib/python3.11/test/test_xml_etree.py", line 1415, in test_simple_xml
2511s     self.assert_event_tags(parser, [('end', 'element')])
2511s   File "/usr/lib/python3.11/test/test_xml_etree.py", line 1400, in assert_event_tags
2511s     self.assertEqual([(action, elem.tag) for action, elem in events],
2511s AssertionError: Lists differ: [] != [('end', 'element')]
2511s 
2511s Second list contains 1 additional elements.
2511s First extra element 0:
2511s ('end', 'element')
2511s 
2511s - []
2511s + [('end', 'element')]
2511s 
2511s ======================================================================
2511s FAIL: test_simple_xml (test.test_xml_etree.XMLPullParserTest.test_simple_xml) (chunk_size=5)
2511s ----------------------------------------------------------------------
2511s Traceback (most recent call last):
2511s   File "/usr/lib/python3.11/test/test_xml_etree.py", line 1418, in test_simple_xml
2511s     self.assert_event_tags(parser, [
2511s   File "/usr/lib/python3.11/test/test_xml_etree.py", line 1400, in assert_event_tags
2511s     self.assertEqual([(action, elem.tag) for action, elem in events],
2511s AssertionError: Lists differ: [('end', 'element')] != [('end', 'element'), ('end', 'empty-element')]
2511s 
2511s Second list contains 1 additional elements.
2511s First extra element 1:
2511s ('end', 'empty-element')
2511s 
2511s - [('end', 'element')]
2511s + [('end', 'element'), ('end', 'empty-element')]
```

[Debian CI]: https://ci.debian.net/packages/p/python3.11/testing/amd64/43739090/

In hope this helps,
Étienne.
