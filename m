From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoreFoundation.tbd hook breaks darwin -> non-darwin cross-compilation
Date: Sat, 27 Jan 2024 14:30:50 +0000
Message-ID: <278348.c1913173641@nixpkgs.nixlore.dev>
In-Reply-To: <278348@nixpkgs.nixlore.dev>
References: <278348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278348#issuecomment-1913173641
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be happy to fix and test this with some guidance. I attempted the suggested fix using `getHostRole` and `role_post`, but it seems `$hostOffset` is not is scope (for `getHostRole`). So I'm a bit out of my depth here.

Edit: I assumed this might only be the case while bootstrapping, but it's not available in `aws-sdk-cpp-aarch64-unknown-linux-gnu` either.

Edit 2: Figured it out. `$hostOffset` is a local variable that gets lost when using `preConfigureHooks`.
