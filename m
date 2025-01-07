From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: lockFile does not escape git branches as expected
Date: Tue, 07 Jan 2025 05:47:57 +0000
Message-ID: <371692.c2574441135@nixpkgs.nixlore.dev>
In-Reply-To: <371692@nixpkgs.nixlore.dev>
References: <371692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371692#issuecomment-2574441135
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We ran into this at $WORK recently, thank you for bringing it up.

After some digging we couldn't quite understand which bits of the generated .cargo-config needed changing:
```toml
[source."<uri escaped url>"]
# ...
branch = "<uri escaped branch name>"
# ...
```
was generated but was problematic
