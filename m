From: "emanuelb" <emanuelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: not reproductible because of LC_UUID
Date: Sat, 03 Aug 2024 07:57:05 +0000
Message-ID: <310964.c2266628867@nixpkgs.nixlore.dev>
In-Reply-To: <310964@nixpkgs.nixlore.dev>
References: <310964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310964#issuecomment-2266628867
X-GitHub-Login: emanuelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding upstream diffoscope:

Can you upload both the artifacts `virt-ssh-helper` so it will be possible to run diffoscope on them and reproduce the issue, so Ill open it upstream if it still relevant and there is other option to see the diff besides using `otool` which is already supported when available (MACOS only) as can be seen in: https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/master/diffoscope/comparators/macho.py#L92-134

In addition when `llvm-objdump` and `llvm-readobj` tools are available which exists on linux via `llvm` package, they can be used for the comparison as well, which was implemented in PR: https://salsa.debian.org/reproducible-builds/diffoscope/-/merge_requests/82

in https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/112 I also suggested to use `scanmacho` as well in the comparison which wasn't implemented.

Regarding the `LC_UUID` diff:

it might be possible to avoid its generation with `no_uuid` flag for llvm, also worth to test if the files are identical after running `llvm-strip`
