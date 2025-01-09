From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: raptor
Date: Thu, 09 Jan 2025 09:27:51 +0000
Message-ID: <368134.c2579570298@nixpkgs.nixlore.dev>
In-Reply-To: <368134@nixpkgs.nixlore.dev>
References: <368134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368134#issuecomment-2579570298
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without having checked, I still believe that at least sonic-visualiser should be able to build with raptor2.

Based on a quick peek at their repo, it seems like it expects  `raptor2`? see: [code search](https://github.com/search?q=repo%3Asonic-visualiser%2Fsonic-visualiser%20raptor&type=code) ([permalink to docs](https://github.com/sonic-visualiser/sonic-visualiser/blob/3496cae8007037259a09301eaff2972b302b4265/COMPILE_linux.md?plain=1#L40); that particular documentation is [4.5 years old](https://github.com/sonic-visualiser/sonic-visualiser/commit/62bd76669f3c0398450262d146c23ea9003c673f))

Given this, i'm honestly a little surprised that nixpkgs builds it against `raptor` and it just... works? really? there's no problem?

I thought it might be because nixpkgs is a major version behind on sonic visualiser, but that's not the case either. we package version 4.5.1 and [even in that tag, they want raptor2](https://github.com/sonic-visualiser/sonic-visualiser/blob/sv_v4.5.1/COMPILE_linux.md) (and that tag is 2 years after the change was made).

Why isn't the sonic-visualiser build incredibly broken if we pass it a major-version-incompatible dependency?
