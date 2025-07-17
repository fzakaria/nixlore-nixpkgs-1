From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Thu, 17 Jul 2025 10:27:02 +0000
Message-ID: <417836.c3083514953@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-3083514953
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bad news: Further tests shows that `pytest` somehow prepend the absolute path of CWD to the `sys.path` of the test modules it runs.

By swapping the source module with a stub (a directory with the same name containing nothing but an empty `__init__.py`)) after installation, the error indicates that the test modules are still using the source module instead of the installed module.

By inserting the line `import sys; print(sys.path)` dynamically into one of the test modules and disabling pytest capturing with `pytestFlags = [ "-s" ]`, we can see that the first element happen to be `'/build/source'`.
