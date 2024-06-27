From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 27 Jun 2024 16:33:53 +0000
Message-ID: <272380.c2195178571@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2195178571
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz the MITM cache derivation downloads files from some specific URLs, and recreates the structure exactly (like `$out/https/example.org/file.jar`). There's no way to make `https/example.org` contain files downloaded from `https/evil.org`.

The MITM proxy doesn't do any URL rewrites either.

Additional files won't do anything as long as Gradle doesn't GET them. The files don't do anything by themselves, they simply make the MITM proxy respond with 200 to Gradle's GET requests.
