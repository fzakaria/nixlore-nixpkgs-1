From: "theory" <theory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install postgreSQL extension pgTAP 1.3.1
Date: Sat, 16 Dec 2023 23:26:22 +0000
Message-ID: <272232.c1858984960@nixpkgs.nixlore.dev>
In-Reply-To: <272232@nixpkgs.nixlore.dev>
References: <272232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272232#issuecomment-1858984960
X-GitHub-Login: theory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect your packaging stuff will need to be updated to add installation of the shared library added to v1.3.1. Just copy `pgtap.so` (I assume the extension is `.so`) from the `lib` directory to the lib directory in your packaging build destination after building pgTAP.

See theory/pgtap#315 for discussion about adding the shared library.
