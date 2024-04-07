From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sun, 07 Apr 2024 08:20:05 +0000
Message-ID: <294933.c2041364014@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041364014
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure I understand, what does this do? It builds the R package from the source included in the arrow-cpp project, instead of building the r package source and linking to arrow-cpp? In that case, we may end up in situations where nixpkgs will supply a more recent (still in-development version) of the R package. This may break in other ways, no?

For example, arrow 15 was released on 21st of January: https://github.com/apache/arrow/releases/tag/apache-arrow-15.0.0

but some more work continued for the r package for quite some time. Wouldn’t your approach install the R packages as it was on the 21st of January?
