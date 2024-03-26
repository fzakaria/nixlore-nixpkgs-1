From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_5.10?=
Date: Tue, 26 Mar 2024 15:45:53 +0000
Message-ID: <297655.c2020793321@nixpkgs.nixlore.dev>
In-Reply-To: <297655@nixpkgs.nixlore.dev>
References: <297655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297655#issuecomment-2020793321
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at this recently, and I believe it's going to be tricky. It appears we can no longer bootstrap the compiler with swift-syntax support, and that means our builds lose support for certain Swift syntax constructs like regex literals.

It was announced a while back that the Swift compiler would start requiring a host Swift toolchain to build, and that's what we need to do. It's a similar situation to Rust in Nix. I don't know how difficult it is to set this up; maybe there's a way to use the official binaries.

Short term, we have a better chance of getting 5.9.2 merged, see #256956. I could really use some help figuring out the CMake installation issue. Could very well be the last hurdle, but I haven't been able to find the time.
