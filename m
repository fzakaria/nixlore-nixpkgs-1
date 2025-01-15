From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Wed, 15 Jan 2025 15:27:56 +0000
Message-ID: <373785.c2593204696@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2593204696
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @alapshin! great observation! This happened because the `extras;google;auto` is listed in [repository2-2.xml](https://dl.google.com/android/repository/repository2-2.xml), where `androidenv/mkrepo.rb` file assumed all of them should be `packages`, not `extras`! It's an exception, so I'll make a PR to handle this.
