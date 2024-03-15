From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] gotosocial: 0.14.1 -> 0.14.2
Date: Fri, 15 Mar 2024 03:12:07 +0000
Message-ID: <295584.c1998862886@nixpkgs.nixlore.dev>
In-Reply-To: <295584@nixpkgs.nixlore.dev>
References: <295584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295584#issuecomment-1998862886
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like golang 1.21.8 fixed some inconsistencies in the `net/mail` package, which upstream gotosocial uses to parse / validate email addresses. Here's the relevant change in golang: https://github.com/golang/go/commit/263c059b09fdd40d9dd945f2ecb20c89ea28efe5. I'd like to:

- Temporarily patch the test in the derivation to handle the new error message
- File an upstream PR to adjust the test
