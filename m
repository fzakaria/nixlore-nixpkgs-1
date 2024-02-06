From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Tue, 06 Feb 2024 20:59:57 +0000
Message-ID: <286360.c1930742061@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1930742061
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this fix #258359?
> 
> It actually does. And I haven't done a complete analysis on why it actually fixed. It was @a-n-n-a-l-e-e who first brought to me that this is what I should look into further to fix the root cause.

i can't run the program in question but was just a guess given that /etc/mtab is a symlink outside of the container and the given the reported error seemed like a reasonable explanation -- the wrapped runtime env should mirror the native runtime as close as possible and without the symlink it is not.
