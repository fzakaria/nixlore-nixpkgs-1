From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Fri, 15 Nov 2024 12:44:58 +0000
Message-ID: <349360.c2478734693@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2478734693
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as my understanding of the codebase, `cargoUpdateHook` is a way to inject a [bash snippet to the buildPhase](https://github.com/NixOS/nixpkgs/blob/7e3ceaa530f63ceff1e894a08050dc89a7eaff9d/pkgs/build-support/rust/fetch-cargo-tarball/default.nix#L114).

Since the entire script is written in Python, and [in the build phase](https://github.com/NixOS/nixpkgs/pull/349360/files#diff-b0fea804753d211e8b2f61a5f88f98a6b094a1db5752a86dbcfc9910fe4665c8R65) the python script is just called, I don't think we have a much of a choice here. Injecting Python isn't as easy as bash.

But I'd let one of the @NixOS/rust maintainers decide this.

EDIT: it does not seem to be even used anywhere
