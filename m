From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ieda: 0-unstable-2024-10-11 -> 0-unstable-2025-03-12
Date: Fri, 14 Mar 2025 05:58:02 +0000
Message-ID: <389235.c2723689016@nixpkgs.nixlore.dev>
In-Reply-To: <389235@nixpkgs.nixlore.dev>
References: <389235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389235#issuecomment-2723689016
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that until upstream support for glog 7 is merged, we have to lock glog to 0.6.0 to avoid compile error.

Possible cause: 
> https://github.com/google/glog/releases/tag/v0.7.0
> - `google::LogSeverity` has been converted to an unscoped enum. This can result in compilation issues if implicit conversion between an int and `google::LogSeverity` was erroneously assumed.
