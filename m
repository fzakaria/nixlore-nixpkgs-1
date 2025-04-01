From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils: error in tests/ls/acl.sh test
Date: Tue, 01 Apr 2025 13:23:03 +0000
Message-ID: <394953.c2769348431@nixpkgs.nixlore.dev>
In-Reply-To: <394953@nixpkgs.nixlore.dev>
References: <394953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394953#issuecomment-2769348431
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the original ERROR was probably due to the `setfacl -d -m user::rwx k` part of the tests/ls/acl.sh script. Details on the particular issue may be in the tests/test-suite.log file.

@prusnak skipping the test should not be an issue. Many tests are skipped in various cases. Perhaps we should be also skipping rather than ERRORing in the initial case, but we'd need the tests/test-suite.log file to help determine that
