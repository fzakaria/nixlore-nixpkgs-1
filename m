From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soft-serve is embedding nix paths that don't get upgraded
Date: Tue, 05 Dec 2023 02:37:27 +0000
Message-ID: <272128.c1839900268@nixpkgs.nixlore.dev>
In-Reply-To: <272128@nixpkgs.nixlore.dev>
References: <272128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272128#issuecomment-1839900268
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing my solution here, I had to patch the source to make it relative so that soft-serve creates new hooks using the `soft` binary:

https://github.com/blurgyy/flames/blob/main/packages/soft-serve-relative-binary-path-in-hooks/executable-name.patch

To make it work at runtime, soft-serve's runtime environment has to contain `soft` in its `PATH`.

The path in already created hooks have to be updated manually.
