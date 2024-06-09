From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: 2.2.2 -> 2.2.3
Date: Sun, 09 Jun 2024 16:58:22 +0000
Message-ID: <318545.c2156698307@nixpkgs.nixlore.dev>
In-Reply-To: <318545@nixpkgs.nixlore.dev>
References: <318545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318545#issuecomment-2156698307
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318545` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- paperwork
- paperwork.dist
- python311Packages.paperwork-backend
- python311Packages.paperwork-backend.dist
- python311Packages.paperwork-shell
- python311Packages.paperwork-shell.dist

  8 packages built:

- python311Packages.openpaperwork-core
- python311Packages.openpaperwork-core.dist
- python311Packages.openpaperwork-gtk
- python311Packages.openpaperwork-gtk.dist
- python312Packages.openpaperwork-core
- python312Packages.openpaperwork-core.dist
- python312Packages.openpaperwork-gtk
- python312Packages.openpaperwork-gtk.dist

Relevant build log:
```log
paperwork-backend> ResourceWarning: Enable tracemalloc to get the object allocation traceback
paperwork-backend> .......
paperwork-backend> ======================================================================
paperwork-backend> FAIL: test_convert_pdf (tests.converter.tests_libreoffice.TestLibreOfficePdf.test_convert_pdf)
paperwork-backend> ----------------------------------------------------------------------
paperwork-backend> Traceback (most recent call last):
paperwork-backend>   File "/build/source/paperwork-backend/tests/converter/tests_libreoffice.py", line 33, in test_convert_pdf
paperwork-backend>     self.assertTrue(self.core.call_success("fs_exists", tmp_url))
paperwork-backend> AssertionError: None is not true
paperwork-backend> 
paperwork-backend> ======================================================================
paperwork-backend> FAIL: test_on_page_get_img_url (tests.model.tests_converted.TestConvertedPdf.test_on_page_get_img_url)
paperwork-backend> ----------------------------------------------------------------------
paperwork-backend> Traceback (most recent call last):
paperwork-backend>   File "/build/source/paperwork-backend/tests/model/tests_converted.py", line 70, in test_on_page_get_img_url
paperwork-backend>     self.assertTrue(os.access(pdf, os.R_OK))
paperwork-backend> AssertionError: False is not true
paperwork-backend> 
paperwork-backend> ======================================================================
paperwork-backend> FAIL: test_sync (tests.model.tests_converted.TestConvertedPdf.test_sync)
paperwork-backend> ----------------------------------------------------------------------
paperwork-backend> Traceback (most recent call last):
paperwork-backend>   File "/build/source/paperwork-backend/tests/model/tests_converted.py", line 90, in test_sync
paperwork-backend>     self.assertTrue(os.access(pdf, os.R_OK))
paperwork-backend> AssertionError: False is not true
paperwork-backend> 
paperwork-backend> ----------------------------------------------------------------------
paperwork-backend> Ran 106 tests in 35.258s
paperwork-backend> 
paperwork-backend> FAILED (failures=3, skipped=1)
paperwork-backend> /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
```
