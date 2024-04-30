From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting dconf num-workspaces does nothing
Date: Tue, 30 Apr 2024 22:14:00 +0000
Message-ID: <307965.c2087550971@nixpkgs.nixlore.dev>
In-Reply-To: <307965@nixpkgs.nixlore.dev>
References: <307965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307965#issuecomment-2087550971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is because you need to use specific numeric constructor. In this case probably either `lib.gvariant.mkInt32` or  `lib.gvariant.mkUint32`.

There is a bug that made the error unnecessarily confusing. I opened a https://github.com/NixOS/nixpkgs/pull/308111 to clarify it.
