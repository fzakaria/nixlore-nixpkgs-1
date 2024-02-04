From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Sun, 04 Feb 2024 23:34:14 +0000
Message-ID: <286341.c1925980996@nixpkgs.nixlore.dev>
In-Reply-To: <286341@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#issuecomment-1925980996
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I poked around the upstream repo, and it appears fastfetch needs `lscpu` from util-linux but not any headers. You might need to wrap it to make sure `lscpu` is available at runtime or patch `src/detection/cpu/cpu_linux.c` with the full path.~~

Just checked further in the derivation and saw that it’s wrapping `buildInputs`, so you’re covered there. util-linux should be conditioned on Linux since it’s not used on Darwin (and causes conflicts with Darwin headers).
