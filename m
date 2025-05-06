From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lilypond: modernise, enable docs
Date: Tue, 06 May 2025 07:01:59 +0000
Message-ID: <393173.c2853480034@nixpkgs.nixlore.dev>
In-Reply-To: <393173@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173#issuecomment-2853480034
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build seems to be broken due to `texi2html`. (`Undefined subroutine &Locale::Messages::dgettext called at /nix/store/7gybx31jp45fvn9xpp5s2w0m17kkc1hf-texi2html-5.0/bin/texi2html line 29628.`) #224761

So it would be good to add `configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-documentation" ];`
