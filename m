From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokuwiki: 2023-04-04a -> 2023-04-04b
Date: Wed, 07 Aug 2024 06:38:27 +0000
Message-ID: <332804.c2272730410@nixpkgs.nixlore.dev>
In-Reply-To: <332804@nixpkgs.nixlore.dev>
References: <332804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332804#issuecomment-2272730410
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build the tests, it seems that PHP is currently broken 
```
error: builder for '/nix/store/qhz26ig0n0d43xapgjwp2rj1nllfi133-php-simplexml-8.1.29.drv' failed with exit code 2;
       last 10 log lines:
       > ---------------------------------------------------------------------
       > Time taken      :    1 seconds
       > =====================================================================
       >
       > =====================================================================
       > FAILED TEST SUMMARY
       > ---------------------------------------------------------------------
       > Bug #79971 (special character is breaking the path in xml function) [tests/bug79971_1.phpt]
       > =====================================================================
       > make: *** [Makefile:136: test] Error 1
       For full logs, run 'nix log /nix/store/qhz26ig0n0d43xapgjwp2rj1nllfi133-php-simplexml-8.1.29.drv'.
error: builder for '/nix/store/izdn6yzbyjb20dgih5lmvn5b4mvghhwq-php-dom-8.1.29.drv' failed with exit code 2;
       last 10 log lines:
       > Test DOMDocument::loadHTMLFile when the file doesn't exist [tests/DOMDocument_loadHTMLfile_error1.phpt]
       > Test DOMDocument::loadXML() detects not-well formed XML [tests/DOMDocument_loadXML_error2_gte2_12.phpt]
       > Test DOMDocument::load() detects not-well formed [tests/DOMDocument_load_error2_gte2_12.phpt]
       > DOMDocument::relaxNGValidate() should fail on invalid RelaxNG file source [tests/DOMDocument_relaxNGValidate_error2.phpt]
       > DOMDocument::saveHTMLFile() should dump the internal document into a file using HTML formatting [tests/DOMDocument_saveHTMLFile_basic.phpt]
       > DOMDocument::saveHTMLFile() should format output on demand [tests/DOMDocument_saveHTMLFile_formatOutput.phpt]
       > DomDocument::schemaValidate() - non-existent schema file [tests/DOMDocument_schemaValidate_error5.phpt]
       > Test 1: Creating Elements with and without Namespaces [tests/dom_create_element.phpt]
       > =====================================================================
       > make: *** [Makefile:136: test] Error 1
       For full logs, run 'nix log /nix/store/izdn6yzbyjb20dgih5lmvn5b4mvghhwq-php-dom-8.1.29.drv'.
```
Probably already fixed in staging-next?
