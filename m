From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Thu, 27 Jun 2024 03:34:15 +0000
Message-ID: <316526.c2193322239@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2193322239
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting a great start on v2!

I built this locally and tried `./result/bin/gpclient connect <SERVER>`.  It quickly fell into a loop repeating this warning:
```
[2024-06-27T03:11:42Z WARN  gpauth::auth_window] Failed to load uri: https://a**********m/o/saml2/idp?idpid=C**********f&SAMLRequest=l**********C&RelayState=d**********%3D with error: TLS/SSL support not available; install glib-networking
```
Next I tried `sudo -E ./result/bin/gpclient connect --default-browser <SERVER>`.  It said:
```
[2024-06-27T03:16:44Z INFO  gpauth::cli] Please continue the authentication process in the default browser
[2024-06-27T03:16:44Z INFO  gpclient::connect] Waiting for the browser authentication to complete...
[2024-06-27T03:16:44Z INFO  gpclient::connect] Listening authentication data on port 42529
```
The browser opened and appeared to authenticate, landing me on a page with this message:

> When you see the dialog on the browser, click Open GlobalProtect. If the dialog does not appear, click here to launch GlobalProtect.

that "click here" is a `globalprotectcallback:...` link; clicking it does nothing.

I base64-decoded the bit after the `globalprotectcallback:...` and got a small html document with a `<prelogin-cookie/>` element in it.

On a hunch, I did `telnet localhost 42529` and pasted in that base64-encoded blob.  That produced this from `gpclient`:
```
[2024-06-27T03:26:46Z INFO  gpclient::connect] Received the browser authentication data from the socket
[2024-06-27T03:26:56Z INFO  gpapi::auth] Parsing SAML auth data...
[2024-06-27T03:26:56Z INFO  gpclient::connect] Failed to connect portal with prelogin: No auth data found
```
Note that I have not actually added this to `environment.systemPackages` and rebuilt; maybe that would help the "click here" link in the browser work, not sure.  Anyway, time for bed here, but I'm happy to test other scenarios if it helps!
