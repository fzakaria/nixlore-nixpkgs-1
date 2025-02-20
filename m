From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dyld: reinit at 1241.17
Date: Thu, 20 Feb 2025 23:33:57 +0000
Message-ID: <383137.c2672947411@nixpkgs.nixlore.dev>
In-Reply-To: <383137@nixpkgs.nixlore.dev>
References: <383137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383137#issuecomment-2672947411
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paparodeo I fixed the build on x86_64-darwin.

The issue is happening in the following header due to a conflict between `endian.h` from XNU and `endian.h` in the SDK. These aren’t the same headers, so when `sys/wait.h` expects certain macros (like `__DARWIN_BYTE_ORDER`) to be defined, they’re not. That results in the test for endianness being equivalent to `0 == 0`, which is true.

https://github.com/apple-oss-distributions/xnu/blob/8d741a5de7ff4191bf97d57b9f54c2f6d4a15585/bsd/sys/wait.h#L194-L230
