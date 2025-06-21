From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: landrun (aarch64-linux)
Date: Sat, 21 Jun 2025 08:11:31 +0000
Message-ID: <418645.c2993453314@nixpkgs.nixlore.dev>
In-Reply-To: <418645@nixpkgs.nixlore.dev>
References: <418645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418645#issuecomment-2993453314
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, because on `x86_64`, for some reason, the output is `${ld-linux-path} => ${ld-linux-path} (${addr})` but on `aarch64`, it is `${ld-linux-path} (${addr})`. And since the output on x86 has `=>` for the ld-linux SO, it doesn't get skipped. On aarch64, it gets skipped. I don't know much about why the output differs.
