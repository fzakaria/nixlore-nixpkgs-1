From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Sun, 04 Feb 2024 23:37:47 +0000
Message-ID: <286341.c1925983985@nixpkgs.nixlore.dev>
In-Reply-To: <286341@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#issuecomment-1925983985
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I poked around the upstream repo, and it appears fastfetch needs `lscpu` from util-linux but not any headers. You might need to wrap it to make sure `lscpu` is available at runtime or patch `src/detection/cpu/cpu_linux.c` with the full path.
> 
> https://github.com/fastfetch-cli/fastfetch/blob/736d5316cc680eae82e60873fd03a1e51e9d2cc2/src/detection/cpu/cpu_linux.c#L173

Since they separate their detection by linux/mac etc. I think we could get away with just moving util-linux to the linux section of buildInputs and wouldn't have the clash on darwin.
