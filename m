From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Tue, 28 Jan 2025 12:53:34 +0000
Message-ID: <375029.c2618921928@nixpkgs.nixlore.dev>
In-Reply-To: <375029@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#issuecomment-2618921928
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed dependency on swtpm for TPM emulation in favour of libtpms, which is included in tpm2-tss by default and requires no setup.

I also added a little code to wait for `tpm2-abrmd` to become available on the session bus before initiating the tests, to avoid spurious test failures.
