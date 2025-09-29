From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Mon, 29 Sep 2025 17:49:23 +0000
Message-ID: <388091.c3348262056@nixpkgs.nixlore.dev>
In-Reply-To: <388091@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#issuecomment-3348262056
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250929174923.wrRm8DINbjl5a55qRA1QknSzH_hDff2moQ00EDuuQWQ@z>

leancrypto as used by gnutls should not rely on ASN.1 routines of leancrypto. It only uses the random number generator code and implementations of PQC algorithms. While I'm also not really happy with this situation, it looks like a suitable way to me to use the package for leancrypto as proposed above in the meantime until nettle gains more features or leancrypto relicenses more of its code (e.g. Red Hat recently granted BSD licenses to its code in leancrypto https://github.com/smuellerDD/leancrypto/commit/2d37afb686d9275cdb7ccd15e7bae02a79c2a75a). Only one file (ASN.1 helper code) stays under GPL 2.0 only at the moment.
