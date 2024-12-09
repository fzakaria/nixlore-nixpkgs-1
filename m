From: "saipavanc" <saipavanc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to connect to gpclient on nixos unstable
Date: Mon, 09 Dec 2024 01:39:52 +0000
Message-ID: <363340.c2526605353@nixpkgs.nixlore.dev>
In-Reply-To: <363340@nixpkgs.nixlore.dev>
References: <363340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363340#issuecomment-2526605353
X-GitHub-Login: saipavanc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it did not work. I have the following trace:
```
[2024-12-09T01:34:50Z INFO  gpclient::cli] gpclient started: 2.3.9 (2024-11-30)
[2024-12-09T01:34:50Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-09T01:34:50Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-09T01:34:50Z INFO  gpauth::cli] gpauth started: 2.3.9 (2024-11-30)
[2024-12-09T01:34:50Z INFO  gpapi::process::browser_authenticator] Launching the default browser...
[2024-12-09T01:34:50Z INFO  gpauth::cli] Please continue the authentication process in the default browser
[2024-12-09T01:34:50Z INFO  gpauth::cli] Listening authentication data on port 33947
[2024-12-09T01:34:50Z INFO  gpauth::cli] If it hangs, please check the logs at `/tmp/gpcallback.log` for more information
[2024-12-09T01:35:07Z INFO  gpauth::cli] Received the browser authentication data from the socket
[2024-12-09T01:35:07Z INFO  gpauth::cli] Authentication completed
[2024-12-09T01:35:07Z INFO  gpapi::portal::config] Retrieve the portal config, user_agent: PAN GlobalProtect
[2024-12-09T01:35:07Z INFO  gpapi::gateway::parse_gateways] Try to parse the external gateways...
[2024-12-09T01:35:07Z INFO  gpclient::connect] Connecting to the only available gateway: vpn-connect2-nit (vpn-connect2.northwestern.edu)
[2024-12-09T01:35:07Z INFO  gpapi::gateway::login] Perform gateway login, user_agent: PAN GlobalProtect
[2024-12-09T01:35:07Z INFO  openconnect::ffi] openconnect version: v9.12
[2024-12-09T01:35:07Z INFO  openconnect::ffi] User agent: PAN GlobalProtect
[2024-12-09T01:35:07Z INFO  openconnect::ffi] VPNC script: /nix/store/fighsxkk4hwh8mdg9vbsz6jsgaikv67s-vpnc-scripts-unstable-2023-01-03/bin/vpnc-script
[2024-12-09T01:35:07Z INFO  openconnect::ffi] OS: linux
[2024-12-09T01:35:07Z INFO  openconnect::ffi] CSD_USER: 1000
[2024-12-09T01:35:07Z INFO  openconnect::ffi] CSD_WRAPPER: (null)
[2024-12-09T01:35:07Z INFO  openconnect::ffi] RECONNECT_TIMEOUT: 300
[2024-12-09T01:35:07Z INFO  openconnect::ffi] MTU: 0
[2024-12-09T01:35:07Z INFO  openconnect::ffi] DISABLE_IPV6: 0
[2024-12-09T01:35:07Z INFO  openconnect::ffi] NO_DTLS: 0
[2024-12-09T01:35:07Z INFO  openconnect::ffi] POST <portal>/ssl-vpn/getconfig.esp
[2024-12-09T01:35:07Z INFO  openconnect::ffi] Connected to 129.105.179.53:443
[2024-12-09T01:35:07Z INFO  openconnect::ffi] SSL negotiation with <portal>
[2024-12-09T01:35:08Z INFO  openconnect::ffi] Connected to HTTPS on <portal> with ciphersuite (TLS1.2)-(ECDHE-SECP256R1)-(RSA-SHA256)-(AES-256-GCM)
[2024-12-09T01:35:08Z INFO  openconnect::ffi] Tunnel timeout (rekey interval) is 180 minutes.
[2024-12-09T01:35:08Z INFO  openconnect::ffi] Idle timeout is 180 minutes.
[2024-12-09T01:35:08Z WARN  openconnect::ffi] GlobalProtect IPv6 support is experimental. Please report results to <openconnect-devel@lists.infradead.org>.
[2024-12-09T01:35:08Z WARN  openconnect::ffi] No MTU received. Calculated 1422 for ESP tunnel
[2024-12-09T01:35:08Z INFO  openconnect::ffi] POST https://<portal>/ssl-vpn/hipreportcheck.esp
[2024-12-09T01:35:08Z WARN  openconnect::ffi] WARNING: Server asked us to submit HIP report with md5sum f3657cf1508c0d28c17cdf2b18e8f775.
        VPN connectivity may be disabled or limited without HIP report submission.
        You need to provide a --csd-wrapper argument with the HIP report submission script.
[2024-12-09T01:35:13Z WARN  openconnect::ffi] Failed to connect ESP tunnel; using HTTPS instead.
[2024-12-09T01:35:14Z INFO  openconnect::ffi] Using vhost-net for tun acceleration, ring size 32
[2024-12-09T01:35:14Z INFO  openconnect::vpn] Connected to VPN, pipe_fd: 11
[2024-12-09T01:35:14Z INFO  gpclient::connect] Wrote PID 94390 to /var/run/gpclient.lock
[2024-12-09T01:35:34Z WARN  openconnect::ffi] GPST Dead Peer Detection detected dead peer!
[2024-12-09T01:35:34Z INFO  openconnect::ffi] POST https://<portal>/ssl-vpn/getconfig.esp
[2024-12-09T01:35:34Z INFO  openconnect::ffi] SSL negotiation with <portal>
[2024-12-09T01:35:34Z INFO  openconnect::ffi] Connected to HTTPS on <portal> with ciphersuite (TLS1.2)-(ECDHE-SECP256R1)-(RSA-SHA256)-(AES-256-GCM)
[2024-12-09T01:35:34Z INFO  openconnect::ffi] Tunnel timeout (rekey interval) is 180 minutes.
[2024-12-09T01:35:34Z INFO  openconnect::ffi] Idle timeout is 180 minutes.
[2024-12-09T01:35:34Z WARN  openconnect::ffi] GlobalProtect IPv6 support is experimental. Please report results to <openconnect-devel@lists.infradead.org>.
[2024-12-09T01:35:34Z INFO  openconnect::ffi] POST https://vpn-connect2.northwestern.edu/ssl-vpn/hipreportcheck.esp
[2024-12-09T01:35:39Z WARN  openconnect::ffi] Failed to connect ESP tunnel; using HTTPS instead.
^C[2024-12-09T01:35:46Z INFO  gpclient::connect] Received the interrupt signal, disconnecting...
[2024-12-09T01:35:46Z INFO  openconnect::ffi] Stopping VPN connection: 11
[2024-12-09T01:35:46Z INFO  openconnect::ffi] POST https://vpn-connect2.northwestern.edu/ssl-vpn/logout.esp
[2024-12-09T01:35:47Z INFO  openconnect::ffi] SSL negotiation with vpn-connect2.northwestern.edu
[2024-12-09T01:35:47Z INFO  openconnect::ffi] Connected to HTTPS on vpn-connect2.northwestern.edu with ciphersuite (TLS1.2)-(ECDHE-SECP256R1)-(RSA-SHA256)-(AES-256-GCM)
[2024-12-09T01:35:47Z INFO  openconnect::ffi] Logout successful.
RTNETLINK answers: No such process
[2024-12-09T01:35:47Z INFO  openconnect::ffi] openconnect_mainloop returned -4, exiting
[2024-12-09T01:35:47Z INFO  gpclient::connect] Removing PID file
```
The same error for ESP tunnel showed up previously I think.
