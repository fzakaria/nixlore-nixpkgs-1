From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Thu, 06 Feb 2025 08:25:20 +0000
Message-ID: <375449.c2639137398@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2639137398
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`otb` has a dependency on `shark`, which is broken.
`spatialite_tools` is now broken because its build system is not linking to `xml2`, which it directly depends on. It should not rely on `spatialite.pc` to add this flag, because libspatialite.so itself doesn't need it.
