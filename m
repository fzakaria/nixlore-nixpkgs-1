From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] CoreFoundation: apply hook to correct platform
Date: Sun, 28 Jan 2024 03:01:19 +0000
Message-ID: <284288.c1913426822@nixpkgs.nixlore.dev>
In-Reply-To: <284288@nixpkgs.nixlore.dev>
References: <284288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284288#issuecomment-1913426822
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to try dropping the hook as an alternate solution. I’m going to make the change locally and see what breaks and if I can successfully build the cross-compilation test case.

The open-source CF was dropped from the stdenv in 23.11 because it was causing crashes on macOS 14 due to hardening that was added to the system CoreFoundation. Being able to swap implementations is not expected to be restored because of that, so it might be easiest to treat CoreFoundation as just a normal framework.
