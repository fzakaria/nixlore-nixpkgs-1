From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] jellyfin/jellyfin-web: 10.9.3 -> 10.9.6
Date: Tue, 18 Jun 2024 02:33:17 +0000
Message-ID: <318923.c2174837312@nixpkgs.nixlore.dev>
In-Reply-To: <318923@nixpkgs.nixlore.dev>
References: <318923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318923#issuecomment-2174837312
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this broke the jellyfin-web stuff:

```
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Jellyfin version: 10.9.6
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Environment Variables: ["[JELLYFIN_LOG_DIR, /var/lib/jellyfin/log]", "[DOTNET_ROOT, /nix/store/996mc4y033bwszya06x9bfqhf6b31fn2-aspnetcore-runtime-8.0.6]"]
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Arguments: ["/nix/store/6k8bgqczqfkhgmc3jnm54br9rlh4fx07-jellyfin-10.9.6/lib/jellyfin/jellyfin.dll", "--datadir", "/var/lib/jellyfin", "--configdir", "/var/lib/jellyfin/config", "--cachedir", "/var/cache/jellyfin", "--logdir", "/var/lib/jellyfin/log"]
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Operating system: NixOS 24.11 (Vicuna)
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Architecture: X64
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: 64-Bit Process: True
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: User Interactive: True
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Processor count: 8
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Program data path: /var/lib/jellyfin
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Log directory path: /var/lib/jellyfin/log
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Config directory path: /var/lib/jellyfin/config
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Cache path: /var/cache/jellyfin
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Web resources path: /nix/store/6k8bgqczqfkhgmc3jnm54br9rlh4fx07-jellyfin-10.9.6/lib/jellyfin/jellyfin-web
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [INF] [1] Main: Application directory: /nix/store/6k8bgqczqfkhgmc3jnm54br9rlh4fx07-jellyfin-10.9.6/lib/jellyfin/
Jun 17 20:25:21 box jellyfin[109458]: [20:25:21] [ERR] [1] Main: The server is expected to host the web client, but the provided content directory is either invalid or empty: /nix/store/6k8bgqczqfkhgmc3jnm54br9rlh4fx07-jellyfin-10.9.6/lib/jellyfin/jellyfin-web. If you do not want to host the web client with the server, you may set the '--nowebclient' command line flag, or set'hostwebclient=false' in your config settings
Jun 17 20:25:21 box systemd[1]: jellyfin.service: Main process exited, code=exited, status=1/FAILURE
```
