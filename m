From: "alex-tee" <alex-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-rc.1
Date: Mon, 29 Apr 2024 10:09:16 +0000
Message-ID: <306959.c2082343247@nixpkgs.nixlore.dev>
In-Reply-To: <306959@nixpkgs.nixlore.dev>
References: <306959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306959#issuecomment-2082343247
X-GitHub-Login: alex-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Astavie 

serd/sord/sratom/lilv are only needed at build time (lilv is used in tests), regardless if that says "runtime dependencies". They are used as "runtime dependencies" by a tool that gets compiled and used during tests, but they are not linked into the main Zrythm binary.

Regarding SDL, it gets marked as required because of `-Dsdl=enabled` in the meson configure flags: https://github.com/NixOS/nixpkgs/pull/306959/files#diff-1adcc62edbc935bfbb269175905b4cc5b0c4a4fd83a2bca9c3ce2a30b1844a40R194

Please remove that as the SDL backend is [broken and experimental](https://manual.zrythm.org/en/getting-started/system-requirements.html#backend-support).
