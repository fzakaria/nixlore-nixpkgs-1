From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Mon, 06 Jan 2025 17:59:41 +0000
Message-ID: <361006.c2573627867@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2573627867
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, only `src/documents/tests/test_migration_document_pages_count.py::TestMigrateDocumentPageCount::testDocumentPageCountMigrated` fails, with `FileNotFoundError: [Errno 2] No such file or directory: '/build/tmpnl2vkz70/file1.pdf'`. It's trying to write to that file, so the temporary directory is either not getting created or is deleted too soon; I wonder therefore if this is related to the recent PR to enable pytest-xdist: #364966 

aha, yes, it succeeded on the third try, so that is just flaky rather than outright broken. (IMO xdist should still be disabled, if it does not consistently work.)
