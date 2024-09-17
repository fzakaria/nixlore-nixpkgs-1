From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Tue, 17 Sep 2024 19:26:27 +0000
Message-ID: <342570.c2356724931@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-2356724931
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: IANAL yet.

> In fact I suspect that we may be obligated to include the licence and copyright notice in all outputs.

Among the reason we split outputs, is saving some bytes and finer garbage-collection.
The location of the files in the filesystem does not look relevant, in the worst case we can just symlink them and/or force the installation of `prog.licenses` output.

> add code to stdenv that tries to automatically find and copy LICENSE and COPYING files

Well, we can add a `installLicense {licenseFiles}` function to `installShellFiles`.

On the other hand I am not a fan of hidden automation.
