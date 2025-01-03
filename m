From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Fix exit status on bootloader install error
Date: Fri, 03 Jan 2025 20:34:16 +0000
Message-ID: <369867.c2569782644@nixpkgs.nixlore.dev>
In-Reply-To: <369867@nixpkgs.nixlore.dev>
References: <369867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369867#issuecomment-2569782644
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we change `die()` to always exit with a non-zero status code if `errno` is `0`? We don't ever use `die` in the happy path.
