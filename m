From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Fri, 21 Mar 2025 12:41:12 +0000
Message-ID: <390996.c2743254718@nixpkgs.nixlore.dev>
In-Reply-To: <390996@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#issuecomment-2743254718
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc as discussed yesterday, there are now two classes:
* `MachineError` that gets the full stacktrace, but a special error-prefix
* `RequestedAssertionFailed` for failing `unittest` assertions and failing `machine.succeed` etc. with a prefix as well and a collapsed stack trace.

I pushed another commit switching to the `ipython` integration of ptpython to not stop interactive sessions on `sys.exit` (fixes #180089 and also the handlers on this branch that use sys.exit after the exception printing).

Let me know if I missed something!
