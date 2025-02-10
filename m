From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Mon, 10 Feb 2025 19:05:22 +0000
Message-ID: <378937.c2648976697@nixpkgs.nixlore.dev>
In-Reply-To: <378937@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#issuecomment-2648976697
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It _is_ related.

Okay, then why does the CLI work perfectly fine outside of the VM? Clearly the test itself is broken and it's unrelated to bw-cli. Did you try running the CLI yourself?



> That failure is a different error

https://logs.ofborg.org/?key=nixos/nixpkgs.379124&attempt_id=278887ba-25ad-48b8-a8a5-8054bfe712cd
```
server # [   33.288443] vaultwarden[1045]: [2025-02-03 16:15:34.857][request][INFO] POST /identity/connect/token
server # [   33.299396] vaultwarden[1045]: [2025-02-03 16:15:34.868][vaultwarden::api::identity][ERROR] Username or password is incorrect. Try again. IP: 2001:db8:1::1. Username: meow@example.com.
server # [   33.307256] vaultwarden[1045]: [2025-02-03 16:15:34.876][response][INFO] (login) POST /identity/connect/token => 400 Bad Request
client # Username or password is incorrect. Try again
(finished: must fail: bw --nointeraction --raw login meow@example.com also_super_secret_ZJWpBKZi668QGt, in 5.66 seconds)
(finished: subtest: can't login to nonexistent account, in 5.66 seconds)
subtest: use the web interface to sign up, log in, and save a password
```

https://logs.ofborg.org/?key=nixos/nixpkgs.378937&attempt_id=28e0439b-52ef-47c9-ae8f-75a7c86a757f

```
server # [   28.510489] vaultwarden[855]: [2025-02-09 21:35:21.967][request][INFO] POST /identity/accounts/prelogin
server # [   28.526156] vaultwarden[855]: [2025-02-09 21:35:21.982][response][INFO] (prelogin) POST /identity/accounts/prelogin => 200 OK
server # [   29.063931] vaultwarden[855]: [2025-02-09 21:35:22.521][request][INFO] POST /identity/connect/token
server # [   29.074763] vaultwarden[855]: [2025-02-09 21:35:22.532][vaultwarden::api::identity][ERROR] Username or password is incorrect. Try again. IP: 2001:db8:1::1. Username: meow@example.com.
server # [   29.084265] vaultwarden[855]: [2025-02-09 21:35:22.542][response][INFO] (login) POST /identity/connect/token => 400 Bad Request
client # Username or password is incorrect. Try again
(finished: must fail: bw --nointeraction --raw login meow@example.com also_super_secret_ZJWpBKZi668QGt, in 6.16 seconds)
(finished: subtest: can't login to nonexistent account, in 6.16 seconds)
subtest: use the web interface to sign up, log in, and save a password
```

How exactly are these errors different?
bw-cli isn't used to create the account, so how is this bw-cli's fault?
The selenium test is clearly broken in some fashion.
