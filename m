From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: GHC ABIs don't match!
Date: Sun, 07 Jul 2024 09:28:45 +0000
Message-ID: <321569.c2212385071@nixpkgs.nixlore.dev>
In-Reply-To: <321569@nixpkgs.nixlore.dev>
References: <321569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321569#issuecomment-2212385071
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after further investigation: This is not a regression but a case which I think never worked. The haskell-language-server shell wrapper which detects mismatches in core dependencies will fail if you have multiple versions of a ghc boot package present at runtime.

For the time being my above mentioned workaround should alleviate this problem, but this is of course annoying. I will need to confer with HLS upstream about this as that wrapper script is directly out of the hls repo.

Thanks again for the report.
