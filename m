From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: 3.8.3 -> 3.8.4 (medium security)
Date: Thu, 21 Mar 2024 09:42:21 +0000
Message-ID: <297657.c2011761863@nixpkgs.nixlore.dev>
In-Reply-To: <297657@nixpkgs.nixlore.dev>
References: <297657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297657#issuecomment-2011761863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure yet, but maybe the best approach will be to patch the dlopen lines to use absolute paths.  That will keep divergence from upstream smaller, keep the faster load times and avoid dealing with RPATHs as that's more fickle (e.g. patchelf auto-stripping these "unnecessary" paths).
