From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Mon, 07 Oct 2024 07:40:04 +0000
Message-ID: <316526.c2396155745@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2396155745
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I followed [this approach](https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2193322239) shared by @jerith666 and I've made some progress.

The following command launches a new tab on my open work browser and I get successfully redirected back to the terminal where I'm prompted to select the gateway. After I do so, I get permission denied errors:

Click to see logs
```console
$ gpclient connect $work-server.com --browser work-browser                                        
[2024-10-07T07:21:46Z INFO  gpclient::cli] gpclient started: 2.3.7 (2024-10-05)
[2024-10-07T07:21:46Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-10-07T07:21:46Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-10-07T07:21:47Z INFO  gpauth::cli] gpauth started: 2.3.7 (2024-10-05)
[2024-10-07T07:21:47Z INFO  gpapi::process::browser_authenticator] Launching browser: work-browser
[2024-10-07T07:21:47Z INFO  gpauth::cli] Please continue the authentication process in the default browser
[2024-10-07T07:21:47Z INFO  gpauth::cli] Listening authentication data on port 45807
[2024-10-07T07:21:47Z INFO  gpauth::cli] If it hangs, please check the logs at `/tmp/gpcallback.log` for more information
[2024-10-07T07:21:55Z INFO  gpauth::cli] Received the browser authentication data from the socket
[2024-10-07T07:21:55Z INFO  gpauth::cli] Authentication completed
[2024-10-07T07:21:55Z INFO  gpapi::portal::config] Retrieve the portal config, user_agent: PAN GlobalProtect
[2024-10-07T07:21:56Z INFO  gpapi::gateway::parse_gateways] Try to parse the external gateways...
> Which gateway do you want to connect to? REDACTED
[2024-10-07T07:22:02Z INFO  gpclient::connect] Connecting to the selected gateway: REDACTED
[2024-10-07T07:22:02Z INFO  gpapi::gateway::login] Perform gateway login, user_agent: PAN GlobalProtect
[2024-10-07T07:22:03Z INFO  openconnect::ffi] openconnect version: v9.12
[2024-10-07T07:22:03Z INFO  openconnect::ffi] User agent: PAN GlobalProtect
[2024-10-07T07:22:03Z INFO  openconnect::ffi] VPNC script: /nix/store/j769xj3qq2q6s6wh4csapr6mw0sig84v-vpnc-scripts-unstable-2023-01-03/bin/vpnc-script
[2024-10-07T07:22:03Z INFO  openconnect::ffi] OS: linux
[2024-10-07T07:22:03Z INFO  openconnect::ffi] CSD_USER: 1000
[2024-10-07T07:22:03Z INFO  openconnect::ffi] CSD_WRAPPER: (null)
[2024-10-07T07:22:03Z INFO  openconnect::ffi] RECONNECT_TIMEOUT: 300
[2024-10-07T07:22:03Z INFO  openconnect::ffi] MTU: 0
[2024-10-07T07:22:03Z INFO  openconnect::ffi] DISABLE_IPV6: 0
[2024-10-07T07:22:03Z INFO  openconnect::ffi] NO_DTLS: 0
[2024-10-07T07:22:03Z INFO  openconnect::ffi] POST https://work-server.com/ssl-vpn/getconfig.esp
[2024-10-07T07:22:03Z INFO  openconnect::ffi] Connected to REDACTED IP ADDRESS
[2024-10-07T07:22:03Z INFO  openconnect::ffi] SSL negotiation with GATEWAY
[2024-10-07T07:22:04Z INFO  openconnect::ffi] Connected to HTTPS on GATEWAY with ciphersuite (TLS1.2)-(ECDHE-SECP256R1)-(RSA-SHA256)-(AES-256-GCM)
[2024-10-07T07:22:04Z INFO  openconnect::ffi] Tunnel timeout (rekey interval) is 2880 minutes.
[2024-10-07T07:22:04Z INFO  openconnect::ffi] Idle timeout is 2880 minutes.
[2024-10-07T07:22:04Z WARN  openconnect::ffi] No MTU received. Calculated 1422 for ESP tunnel
[2024-10-07T07:22:04Z INFO  openconnect::ffi] POST https://work-server.com/ssl-vpn/hipreportcheck.esp
[2024-10-07T07:22:04Z WARN  openconnect::ffi] WARNING: Server asked us to submit HIP report with md5sum 109cd121dfdf5faf1f420ca7fab50501.
        VPN connectivity may be disabled or limited without HIP report submission.
        You need to provide a --csd-wrapper argument with the HIP report submission script.
[2024-10-07T07:22:04Z INFO  openconnect::ffi] ESP session established with server
[2024-10-07T07:22:04Z INFO  openconnect::ffi] ESP tunnel connected; exiting HTTPS mainloop.
mkdir: cannot create directory ‘/var/run/vpnc’: Permission denied
[2024-10-07T07:22:04Z WARN  openconnect::ffi] Failed to bind local tun device (TUNSETIFF): Operation not permitted
[2024-10-07T07:22:04Z WARN  openconnect::ffi] To configure local networking, openconnect must be running as root
    See https://www.infradead.org/openconnect/nonroot.html for more information
mkdir: cannot create directory ‘/var/run/vpnc’: Permission denied
[2024-10-07T07:22:04Z WARN  openconnect::ffi] Failed to bind local tun device (TUNSETIFF): Operation not permitted
[2024-10-07T07:22:04Z WARN  openconnect::ffi] To configure local networking, openconnect must be running as root
    See https://www.infradead.org/openconnect/nonroot.html for more information
[2024-10-07T07:22:04Z WARN  openconnect::ffi] Set up tun device failed
[2024-10-07T07:22:04Z INFO  openconnect::ffi] POST https://work-server.com/ssl-vpn/logout.esp
[2024-10-07T07:22:04Z INFO  openconnect::ffi] SSL negotiation with GATEWAY
[2024-10-07T07:22:05Z INFO  openconnect::ffi] Connected to HTTPS on GATEWAY with ciphersuite (TLS1.2)-(ECDHE-SECP256R1)-(RSA-SHA256)-(AES-256-GCM)
[2024-10-07T07:22:05Z INFO  openconnect::ffi] Logout successful.
[2024-10-07T07:22:05Z INFO  openconnect::ffi] openconnect_mainloop returned -5, exiting
```
So I tried the same command but with `sudo`. My default "work-browser" (firefox) I run as a user no longer works, so the process hangs. I had to install `chromium` at the system level and I got further.
```console
$ sudo gpclient connect $work-server.com --browser chromium
...
[2024-10-07T07:30:20Z INFO  gpapi::process::browser_authenticator] Launching browser: chromium
[2024-10-07T07:30:20Z INFO  gpauth::cli] Please continue the authentication process in the default browser
[2024-10-07T07:30:20Z INFO  gpauth::cli] Listening authentication data on port 39543
[2024-10-07T07:30:20Z INFO  gpauth::cli] If it hangs, please check the logs at `/tmp/gpcallback.log` for more information
```
Unfortunately, it fails to execute the callback so it just hangs on the terminal.

I tried sending the prelogin-cookie/callback base64 string as follows:
```console
$ echo PRELOGIN_COOKIE | ncat localhost 39543
```
But I just get "Invalid auth data", so I'm missing this last piece:
```console
$ [2024-10-07T07:32:02Z INFO  gpauth::cli] Received the browser authentication data from the socket
[2024-10-07T07:32:02Z WARN  gpapi::auth] Failed to decode SAML auth data: Invalid byte 10, offset 380.
[2024-10-07T07:32:02Z INFO  gpauth::cli] Authentication completed
[2024-10-07T07:32:02Z INFO  gpclient::connect] Failed to connect portal with prelogin: Invalid auth data

Error: Invalid auth data
```
