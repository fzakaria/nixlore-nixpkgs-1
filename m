From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: split output
Date: Fri, 16 Aug 2024 07:50:25 +0000
Message-ID: <334825.c2293010227@nixpkgs.nixlore.dev>
In-Reply-To: <334825@nixpkgs.nixlore.dev>
References: <334825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334825#issuecomment-2293010227
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that is possible too. I don't really know the extent of the differences between these two versions though, and I worry that replacing the version of tcmalloc with the slightly different google version may lead to surprises down the line (such as errors that only seem to happen on Nix but which can't be reproduced on dev machines running something else).

For what it's worth, getting tcmalloc_minimal on Debian would get you the version from gperftools. It looks like the same goes for Fedora. I think it's therefore reasonable to assume that most (non-google) packages depending on tcmalloc would be expecting to get it from gperftools.
