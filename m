From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 20:36:54 +0000
Message-ID: <350777.r2434348639@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#pullrequestreview-2434348639
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The new changes do not work since the copied desktop entry will need to be patched using `substituteInPlace`.

```
❯ sudo -E gpclient connect --default-browser XXXX
Place your right index finger on the fingerprint reader
Failed to match fingerprint
Place your right index finger on the fingerprint reader
[2024-11-13T20:32:26Z INFO  gpclient::cli] gpclient started: 2.3.9 (2024-11-13)
[2024-11-13T20:32:26Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-11-13T20:32:26Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-11-13T20:32:28Z INFO  gpauth::cli] gpauth started: 2.3.9 (2024-11-13)
[2024-11-13T20:32:28Z INFO  gpapi::process::browser_authenticator] Launching the default browser...
[2024-11-13T20:32:28Z INFO  gpauth::cli] Please continue the authentication process in the default browser
[2024-11-13T20:32:28Z INFO  gpauth::cli] Listening authentication data on port 36861
[2024-11-13T20:32:28Z INFO  gpauth::cli] If it hangs, please check the logs at `/tmp/gpcallback.log` for more information
# Hangs here
```
