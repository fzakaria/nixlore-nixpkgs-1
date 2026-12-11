From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add withUpki option
Date: Fri, 11 Dec 2026 14:25:58 +0000
Message-ID: <578400.c7623546298@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400#issuecomment-7623546298
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correct, there's at least a couple different loops between openssl -> cmake -> llvm -> rustc, dependencies on python on the path to rustc, dependencies of cargo (curl, libssh2, and libgit2, all (off the top of my head, don't quote me) depend on openssl), etc. in there. we can almost certainly make it work, it's just going to require very careful analysis of our bootstrap chains through rustc/cargo to see how unpleasant that's going to be / how many paths that's going to add to the bootstrap chain and where to best cut those cycles. unfortunately, openssl is near the root of a ton of trees and rust is ehm, further up than we'd like :(
