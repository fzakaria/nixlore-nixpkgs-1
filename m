From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbill, motif: fix clang build
Date: Sun, 26 May 2024 07:23:57 +0000
Message-ID: <314766.c2132104269@nixpkgs.nixlore.dev>
In-Reply-To: <314766@nixpkgs.nixlore.dev>
References: <314766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314766#issuecomment-2132104269
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure they're benign? My understanding is that they'll only be benign if all implicitly declared functions return int, and take int for all arguments (or at least an equally sized type).  (There's a reason Clang has made this an error by default.)

The right way to fix this would be to make sure there aren't any implicitly defined functions.  I did that for Linux in #302635, but apparently it still needs some work for macOS.
