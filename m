From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages.nvidia_x11
Date: Wed, 03 Apr 2024 16:02:50 +0000
Message-ID: <301221.c2035008314@nixpkgs.nixlore.dev>
In-Reply-To: <301221@nixpkgs.nixlore.dev>
References: <301221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301221#issuecomment-2035008314
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit is required to support drivers that are compressed with zstd, which all the new ones are.

The problem is that NixGL throws away the dependency that provides bsdtar, which causes the issue you're seeing.
