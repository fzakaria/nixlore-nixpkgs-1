From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Thu, 10 Apr 2025 11:54:04 +0000
Message-ID: <397290.c2792492138@nixpkgs.nixlore.dev>
In-Reply-To: <397290@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#issuecomment-2792492138
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I checked the source and didn’t find anything suspicious there. Then I decided to look into other Nix packages that use the maturin hook to see if they had the same ordering issue—and I confirmed that at least four other packages show the same problem. I didn’t keep going after that since it was clear the issue likely originates from maturin.

I took a look at the maturin source code (I'm not very familiar with Rust), but I tried patching [#L156](https://github.com/PyO3/maturin/blob/895bff5eae7e0e65d36d087c6a9efff5b719f31f/src/module_writer.rs#L156) and [#L392](https://github.com/PyO3/maturin/blob/895bff5eae7e0e65d36d087c6a9efff5b719f31f/src/module_writer.rs#L392) to sort the `self.record` before writing to the RECORD file, and the patch seems to work fine.

I'll push my update shortly and also propose this in a pr upstream
