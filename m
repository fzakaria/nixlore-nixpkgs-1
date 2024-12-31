From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xar: fix build on GCC14
Date: Tue, 31 Dec 2024 09:42:39 +0000
Message-ID: <368920.c2566291457@nixpkgs.nixlore.dev>
In-Reply-To: <368920@nixpkgs.nixlore.dev>
References: <368920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368920#issuecomment-2566291457
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors are all due to discarding the return code of `asprintf`. If we want to handle these in the code, we'd need to decide what we want to do in the case `asprintf` fails. I assume we'd just `exit(1)` as asprintf can only really fail if memory allocation fails?
