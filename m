From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Tue, 17 Jun 2025 12:36:45 +0000
Message-ID: <417331.c2980211328@nixpkgs.nixlore.dev>
In-Reply-To: <417331@nixpkgs.nixlore.dev>
References: <417331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417331#issuecomment-2980211328
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofalvai I don't know for certain if it's the test or the test runner causing the crashes.

From my empirical testing, I do know that skipping that test reduces the crash rate from ~50% to 0%, in Deno 2.3.5, based on 500 executions. In Deno 2.3.6, the test `ops::tests::tcp_set_keepalive` also needs to be skipped to completely eliminate SIGSEGV crashes.

EDIT: the coredump suggests that these tests might not be the true causes of the SIGSEGV crashes
