From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bb: fix bulid by setting C std to c89
Date: Tue, 14 May 2024 08:04:15 +0000
Message-ID: <311302.c2109537422@nixpkgs.nixlore.dev>
In-Reply-To: <311302@nixpkgs.nixlore.dev>
References: <311302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311302#issuecomment-2109537422
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the problem is that the C standard does not define constants like M_PI. The build on darwin probably succeeds because clang is less strict on following the standard. The correct "standard" here is gnu89, but I don't know if that works on compilers other than gcc.
