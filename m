From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure:`or-tools` on `x86_64-darwin`: "no member named 'aligned_alloc' in the global namespace"
Date: Tue, 05 Dec 2023 02:42:49 +0000
Message-ID: <272156.c1839904283@nixpkgs.nixlore.dev>
In-Reply-To: <272156@nixpkgs.nixlore.dev>
References: <272156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272156#issuecomment-1839904283
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aligned_alloc` isn't available until macOS 10.15, while x86_64-darwin defaults to SDK 10.12.

I guess something like `stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;` in an additional override might help.
