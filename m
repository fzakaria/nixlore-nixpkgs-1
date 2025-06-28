From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Sat, 28 Jun 2025 16:07:27 +0000
Message-ID: <420437.c3015619279@nixpkgs.nixlore.dev>
In-Reply-To: <420437@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#issuecomment-3015619279
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `python312Packages.frictionless` by explicitly adding the Excel-related packages required for the tests to the check inputs. The full `excel` format still does not function nor do we claim to.

It happens to work in the 3.13 case since those packages are implicitly added to the `PYTHONPATH` via `visidata` which is a top-level package that does `python3Packages.callPackage`. This in itself is not ideal but is outside of the scope of this PR.
