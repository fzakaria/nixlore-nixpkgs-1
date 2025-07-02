From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: refactor json.load() logic for better error message
Date: Wed, 02 Jul 2025 22:52:30 +0000
Message-ID: <421916.c3029565358@nixpkgs.nixlore.dev>
In-Reply-To: <421916@nixpkgs.nixlore.dev>
References: <421916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421916#issuecomment-3029565358
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for a user‐facing error a print is more appropriate. Tools shouldn’t throw exceptions to the user unless something went wrong internally. But it should `sys.exit(1)` after printing the error (to `sys.stderr`).
