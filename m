From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Fri, 04 Jul 2025 10:19:00 +0000
Message-ID: <421233.c3035388668@nixpkgs.nixlore.dev>
In-Reply-To: <421233@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#issuecomment-3035388668
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduced a race condition in the OCR code that -- from time to time -- makes `tesseract` fail.  Reason is that `.with_suffix` is used to create unique filenames for `magick`, but that attempt is negated by a later `.with_suffix(".png")`.  [I already created a pull request to fix it](https://github.com/NixOS/nixpkgs/pull/422370).

Sorry, I recall that I saw such an error when I first tested this with some of my own vm tests, but I suspected other reasons then (my vm tests are unfortunatelly quite flakey as they are) and didn't have the time to investigate until now.
