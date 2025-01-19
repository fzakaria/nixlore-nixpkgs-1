From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 3.1 -> 4.0.1
Date: Sun, 19 Jan 2025 11:26:17 +0000
Message-ID: <357342.c2600818244@nixpkgs.nixlore.dev>
In-Reply-To: <357342@nixpkgs.nixlore.dev>
References: <357342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357342#issuecomment-2600818244
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add version 3.1?
Not all applications support version 4.x:
```
genfiles: re2c version 4.0.1 (ok)
genfiles: Generating Zend parser and lexer files
Zend/zend_language_scanner.l:1794:19: warning: escape has no effect: '\*' [-Wuseless-escape]
Zend/zend_language_scanner.l:1798:19: warning: escape has no effect: '\*' [-Wuseless-escape]
bison -l  -v -d Zend/zend_ini_parser.y -o Zend/zend_ini_parser.c
Zend/zend_ini_scanner.l:379:13: warning: escape has no effect: '\.' [-Wuseless-escape]
Zend/zend_ini_scanner.l:379:32: warning: escape has no effect: '\.' [-Wuseless-escape]
Zend/zend_ini_scanner.l:386:27: warning: escape has no effect: '\[' [-Wuseless-escape]
Zend/zend_ini_scanner.l:387:11: warning: escape has no effect: '\[' [-Wuseless-escape]
Zend/zend_ini_scanner.l:654:7: warning: unreachable rule in condition 'INITIAL' (shadowed by rules at lines 401, 476, 486, 557, 633, 638, 643) [-Wunreachable-rules]
Zend/zend_ini_scanner.l:629:50: warning: unreachable rule in condition 'ST_OFFSET' (shadowed by rule at line 575) [-Wunreachable-rules]
Zend/zend_ini_scanner.l:629:50: warning: unreachable rule in condition 'ST_SECTION_VALUE' (shadowed by rule at line 575) [-Wunreachable-rules]
Zend/zend_ini_scanner.l:654:7: warning: unreachable rule in condition 'ST_VALUE' (shadowed by rules at lines 543, 549, 553, 561, 565, 571, 579, 629, 649) [-Wunreachable-rules]
Zend/zend_ini_scanner.l:654:7: warning: unreachable rule in condition 'ST_DOUBLE_QUOTES' (shadowed by rules at lines 584, 589) [-Wunreachable-rules]
Zend/zend_ini_scanner.l:654:7: warning: unreachable rule in condition 'ST_RAW' (shadowed by rules at lines 495, 543, 649) [-Wunreachable-rules]
genfiles: Generating phpdbg parser and lexer files
sapi/phpdbg/phpdbg_lexer.l:80:20: warning: escape has no effect: '\.' [-Wuseless-escape]
sapi/phpdbg/phpdbg_lexer.l:64:0: warning: control flow in condition 'NORMAL' is undefined for strings that match
        '\x22 [\x0\xA]'
        '\x27 [\x0\xA]'
        '\x22 \x22 [\x0\x9-\xA\xD\x20\x23]'
...
```
