From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 03 Jun 2025 02:05:50 +0000
Message-ID: <395169.c2933114510@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2933114510
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libarchive and GHC problems are due to the store being infected with `com.apple.provenance` xattrs. I have a patch for GHC for which I need to open a PR. libarchive is fixed by https://github.com/NixOS/nixpkgs/pull/409300.

Update: https://github.com/NixOS/nixpkgs/pull/413450 fixes the GHC xattr issue.
