From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Ollama in 24.05 Stable
Date: Fri, 07 Jun 2024 05:04:44 +0000
Message-ID: <316919.c2154013548@nixpkgs.nixlore.dev>
In-Reply-To: <316919@nixpkgs.nixlore.dev>
References: <316919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316919#issuecomment-2154013548
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, rocblas is probably the most important, as it required overrides to enable generating tensile files, and as far as I understand only default packages without overrides are added to the nix cache by default, though my knowledge of the nix cache is pretty fuzzy/imprecise.

However, building ollama itself with rocm is a close second in terms of compilation time and system resource use. I believe it would be necessary to cache both rocblas and ollama to see anything close to a full resolution of this problem.
