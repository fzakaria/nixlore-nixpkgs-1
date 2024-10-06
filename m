From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: rustls -> native-tls
Date: Sun, 06 Oct 2024 22:09:37 +0000
Message-ID: <346497.c2395603424@nixpkgs.nixlore.dev>
In-Reply-To: <346497@nixpkgs.nixlore.dev>
References: <346497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346497#issuecomment-2395603424
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there’s a meaningful functionality difference for users (e.g. more protocol versions supported with OpenSSL?), then that could be reasonable. I don’t think we should just delegate every packaging decision to users, though, especially ones trading off memory safety for a megabyte of storage.

The [upstream change that added `native-tls` support](https://github.com/tealdeer-rs/tealdeer/pull/303) justifies it with support for architectures like PowerPC and MIPS. We can’t compile Rust code for MIPS at present. Maybe we can for PowerPC? I’m not sure if there are any NixOS‐on‐PowerPC users (it’s certainly not a platform we support in any official capacity).
