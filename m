From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Thu, 02 May 2024 22:37:01 +0000
Message-ID: <291763.c2091861714@nixpkgs.nixlore.dev>
In-Reply-To: <291763@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#issuecomment-2091861714
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the difference between nativeBuildInputs and buildInputs only matters for cross builds, where e.g. a x86 machine builds a ARM package. nativeBuildInputs would then be the x86 versions which can run on the host during build, while buildInputs would be ARM packages that get linked and propagated into the final build artifact. nativeBuildInputs get added to PATH, while buildInputs are added to configure scripts and such.
