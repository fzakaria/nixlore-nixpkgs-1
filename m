From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce stub-ld build time closure
Date: Tue, 14 Jan 2025 17:34:48 +0000
Message-ID: <373776.c2590660955@nixpkgs.nixlore.dev>
In-Reply-To: <373776@nixpkgs.nixlore.dev>
References: <373776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373776#issuecomment-2590660955
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the reason for needing it to be statically linked actually?

They also need to be relocatable on top of statically linked because the actual elf binary is already mapped when the link-loader is executed. Chaining elf interpreter would be quite difficult to implement since it's unclear what state the first link-loader would left behind before entering the second one.
