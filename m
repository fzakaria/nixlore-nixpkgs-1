From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 27 Jun 2024 09:13:33 +0000
Message-ID: <272380.r2144753138@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#pullrequestreview-2144753138
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand if/how the problem mentioned in https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858007160 was fixed.

For example, what happens if I replace `https://repo.maven.apache.org/maven2` with `https://malicious-repo.example.org` in `deps.json`? Will gradle fail to look up the package from apache.org through the MITM proxy or will it accept the replacement as long as the name/version matches? At a first glance it looks like it will fail because you are MITMing even during the actual build, not just during the generation of `deps.json`, is that correct?

What happens if I add additional malicious packages that are not supposed to be used? Will they interfere in any way with the build process or will they just bloat the cache?
