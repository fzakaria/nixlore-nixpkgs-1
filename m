From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-azure-cli
Date: Fri, 27 Oct 2023 06:08:42 +0000
Message-ID: <263510.c1782351090@nixpkgs.nixlore.dev>
In-Reply-To: <263510@nixpkgs.nixlore.dev>
References: <263510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263510#issuecomment-1782351090
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will investigate this failure and try to fix it (by using Python 3.11), but the build was working before (We may temporarily fix it using #263637 as a workaround), some dependencies must have been changed, from before, not sure which one is causing this failure, I'd need to bisect commits on master branch, I guess...

The failure is because of python3.11, the tests didn't work properly on 3.11. Upstream fixed those tests for a future release. For now we can either rollback the python used to 3.10, or back port the tests fixed. From what I tested, nothing is broken on 3.11 except for those tests.
