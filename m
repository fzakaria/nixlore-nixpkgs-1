From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: prefer user env binaries at runtime
Date: Tue, 26 Nov 2024 13:47:14 +0000
Message-ID: <358883.c2500848779@nixpkgs.nixlore.dev>
In-Reply-To: <358883@nixpkgs.nixlore.dev>
References: <358883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358883#issuecomment-2500848779
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, how uwsm's environment preloader works: `sh` (as found by uwsm's python process) is launched with environment derived directly from the current systemd environment. This `sh` sources plugins, shell profile files, and uwsm env files, then prints environment via `exec env -0`. This output is parsed. Difference between initial systemd environment and `env` output (plus/minus some (ex/in)clusions) is then exported into systemd environment.

`PATH` is in always_export set. So it should always result in whatever the final `env` sees, which should come from systemd -> plugins -> profile files -> uwsm env files. Stock plugins do not modify `PATH`.
