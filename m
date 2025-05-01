From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetty_12: 12.0.14 -> 12.0.19, jetty_11: 11.0.24 -> 11.0.25
Date: Thu, 01 May 2025 09:41:51 +0000
Message-ID: <403143.r2809533245@nixpkgs.nixlore.dev>
In-Reply-To: <403143@nixpkgs.nixlore.dev>
References: <403143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403143#pullrequestreview-2809533245
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Jetty 11 works.

However Jetty 12 fails to build:

```
❯ nix build .#jetty_12
error: builder for '/nix/store/36ksgjvaxx7nkzfaj3shi8al3ng687vv-jetty-home-12.0.20.tar.gz.drv' failed with exit code 1;
       last 19 log lines:
       >
       > trying https://repo1.maven.org/maven2/org/eclipse/jetty/jetty-home/12.0.20/jetty-home-12.0.20.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download jetty-home-12.0.20.tar.gz from any mirror
       For full logs, run:
         nix log /nix/store/36ksgjvaxx7nkzfaj3shi8al3ng687vv-jetty-home-12.0.20.tar.gz.drv
error: 1 dependencies of derivation '/nix/store/l9rq70kd6nq3pysd9q7vv02zq9m4kskw-jetty-12.0.20.drv' failed to build
```
