From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 00:38:07 +0000
Message-ID: <350777.r2431195901@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#pullrequestreview-2431195901
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for working on this. I have been testing the change in the background and taking some time to do review. Noticed some breaking functionality issues.

```
~ took 36s 
❯ sudo -E gpclient connect --default-browser XXXXX
Place your right index finger on the fingerprint reader
[2024-11-13T00:33:42Z INFO  gpclient::cli] gpclient started: 2.3.7 (2024-11-13)
[2024-11-13T00:33:42Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-11-13T00:33:42Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-11-13T00:33:42Z INFO  gpauth::cli] gpauth started: 2.3.7 (2024-11-13)
[2024-11-13T00:33:42Z INFO  gpapi::process::browser_authenticator] Launching the default browser...
[2024-11-13T00:33:42Z INFO  gpauth::cli] Please continue the authentication process in the default browser
[2024-11-13T00:33:42Z INFO  gpauth::cli] Listening authentication data on port 46093
[2024-11-13T00:33:42Z INFO  gpauth::cli] If it hangs, please check the logs at `/tmp/gpcallback.log` for more information
[2024-11-13T00:33:50Z INFO  gpauth::cli] Received the browser authentication data from the socket
[2024-11-13T00:33:50Z INFO  gpapi::auth] Got CAS auth data from globalprotectcallback
[2024-11-13T00:33:50Z INFO  gpauth::cli] Authentication completed
[2024-11-13T00:33:50Z INFO  gpapi::portal::config] Retrieve the portal config, user_agent: PAN GlobalProtect
[2024-11-13T00:33:51Z INFO  gpapi::portal::config] Found internal-host-detection, performing DNS lookup
[2024-11-13T00:33:51Z WARN  gpapi::portal::config] rDNS lookup failed for 10.10.10.54: failed to lookup address information: Name or service not known
[2024-11-13T00:33:51Z INFO  gpapi::gateway::parse_gateways] Try to parse the external gateways...
> Which gateway do you want to connect to? US West (us-west-g-nvidiait.gpnyngscyng.gw.gpcloudservice.com)
[2024-11-13T00:33:53Z INFO  gpclient::connect] Connecting to the selected gateway: US West (XXXXXXXXXXXXXXXXXXXXXXXX)
[2024-11-13T00:33:53Z INFO  gpapi::gateway::login] Perform gateway login, user_agent: PAN GlobalProtect
[2024-11-13T00:33:58Z INFO  gpclient::connect] Failed to connect portal with prelogin: Failed to find vpnc-script

Error: Failed to find vpnc-script
```
