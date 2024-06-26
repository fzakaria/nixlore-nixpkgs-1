From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 26 Jun 2024 22:59:29 +0000
Message-ID: <272380.c2192756714@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2192756714
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied a lot of the suggestions. Most importantly, redirects are now not recorded (i.e. if the URL A redirects to B, then A's contents is considered to be equal to B's contents), and xml files are not included in the lockfiles anymore, they are instead generated based on the available jar/pom files. This further reduces the lockfiles' size, and it also means there should be no security issues with lockfiles (i.e. no way to embed malicious .jar/.pom files in them), which is important as lockfiles are much less likely to be thoroughly reviewed by humans than the derivation code.

There's definitely more stuff that could be done, most importantly in regards to the update scripts' compatibility with different system configurations. However, I'm not super knowledgeable on how `nix-shell` works, so I'd appreciate some help here.
