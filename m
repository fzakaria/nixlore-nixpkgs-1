From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 15:06:39 +0000
Message-ID: <365057.c2563784592@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563784592
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it's like that is because I was running into infinite recursions and cases where things weren't applying correctly. Darwin uses the `apple` toolchain, not the `llvm` one. If Darwin tries using the `llvm` one then we get infinite recursions within libunwind and libcxx.
