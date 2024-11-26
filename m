From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor fails for duplicate versions of same crate
Date: Tue, 26 Nov 2024 17:11:36 +0000
Message-ID: <359340.c2501488492@nixpkgs.nixlore.dev>
In-Reply-To: <359340@nixpkgs.nixlore.dev>
References: <359340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359340#issuecomment-2501488492
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's funny is that not even `cargo vendor` (the official vendor implementation) can handle this:
```
error: failed to sync

Caused by:
  found duplicate version of package `core-foundation-sys v0.8.6` vendored from two sources:

  	source 1: registry `crates-io`
  	source 2: https://github.com/madsmtm/core-foundation-rs.git?rev=7d593d016175755e492a92ef89edca68ac3bd5cd#7d593d01
 ```
