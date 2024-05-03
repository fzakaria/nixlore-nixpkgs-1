From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace opencflite with CoreFoundation from Swift
Date: Fri, 03 May 2024 19:32:37 +0000
Message-ID: <308342.c2093646637@nixpkgs.nixlore.dev>
In-Reply-To: <308342@nixpkgs.nixlore.dev>
References: <308342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308342#issuecomment-2093646637
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s a third implementation in nixpkgs: swiftPackages.Foundation on Linux includes CoreFoundation. There’s no separate `libCoreFoundation.so`, but the symbols appear to be included in `libFoundation.so`. One complication is there are no headers. Those would have to be added to the output.

Whether to merge or replace opencflite with the other implementations is up to @wegank, but I would be against adding a top-level CoreFoundation package. It risks creating confusion about whether it should be used on Darwin and could cause packages to depend on it accidentally and unintentionally. The source-based CF was dropped on x86_64-darwin for 23.11, and the changes for 24.11 will finish removing the hooks that supported it. It’s too much of a maintenance burden, and newer releases of macOS have issues with it due to added hardening in the system CoreFoundation.
