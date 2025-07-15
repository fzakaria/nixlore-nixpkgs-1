From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Tue, 15 Jul 2025 21:01:59 +0000
Message-ID: <425335.c3075649495@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3075649495
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Textual upstream issue: [Textualize/textual#5868 (comment)](https://github.com/Textualize/textual/issues/5868#issuecomment-3073055757)
> 
> Until that's resolved there's not a lot we can do I think

I'm aware of that issue, but I doubt that caused it. I downgraded tree-sitter-markdown to an older version at https://github.com/NixOS/nixpkgs/pull/424541 to work around it, and the error logs hint at an other cause:

```console
textual> FAILED tests/test_widget.py::test_widget_construct - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_languages.py::test_setting_builtin_language_via_attribute - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_languages.py::test_setting_unknown_language - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_languages.py::test_update_highlight_query - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_languages.py::test_setting_builtin_language_via_constructor - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_languages.py::test_setting_language_to_none - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_languages.py::test_register_language - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_setting_themes.py::test_registering_and_setting_theme - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_setting_themes.py::test_default_theme - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_setting_themes.py::test_setting_unknown_theme_raises_exception - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
textual> FAILED tests/text_area/test_setting_themes.py::test_setting_builtin_themes - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
```

I was trying to bisect it, but of course every big python update is in staging, these commits were suspicious at first:
- b0ca5ddc9916
- 2c0bcc528627 (not so much)
- cb1217478722
- 2e433f173c7b

And I cant really test them (or revert and test textual), because most of the time `tree-sitter` itself is broken on the last few days of staging:
```console
tree-sitter> FAILED tests/test_lookahead_iterator.py::TestLookaheadIterator::test_lookahead_iterator - ValueError: Incompatible Language version 15. Must be between 13 and 14
tree-sitter> FAILED tests/test_tree.py::TestTree::test_walk - ValueError: Incompatible Language version 15. Must be between 13 and 14
```
