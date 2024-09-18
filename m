From: "brianmcgee" <brianmcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saucectl: init at 0.183.0
Date: Wed, 18 Sep 2024 13:01:50 +0000
Message-ID: <336737.c2358410688@nixpkgs.nixlore.dev>
In-Reply-To: <336737@nixpkgs.nixlore.dev>
References: <336737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336737#issuecomment-2358410688
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a test failure when building locally on `x86_64-linux`:
```
--- FAIL: TestNewRequestWithContext (0.00s)
    --- FAIL: TestNewRequestWithContext/expect_headers (0.00s)
        request_test.go:43: Headers got = &{GET http://localhost HTTP/1.1 1 1 map[User-Agent:[saucectl/0.183.0]] <nil> <nil> 0 [] false localhost map[] map[] <nil> map[]   <nil> <nil> <nil> {{}} <nil> [] map[]}, want map[User-Agent:[saucectl/0.0.0+unknown]]
2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:32911/rest/v1.1/info/platforms/all
2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:32911/rest/v1.1/info/platforms/all
2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:44655/rest/v1/DummyUser/tunnels?all=true&full=true
2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:44655/rest/v1/DummyUser/tunnels?all=true&full=true
2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:44655/rest/v1/DummyUser/tunnels?all=true&full=true
2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:44655/rest/v1/DummyUser/tunnels?all=true&full=true
FAIL
FAIL    github.com/saucelabs/saucectl/internal/http     14.317s
FAIL
error: builder for '/nix/store/sz1m9f2m3jpj6sn4ygq2c923sxh5qcfm-saucectl-0.183.0.drv' failed with exit code 1;
       last 25 log lines:
       > ok    github.com/saucelabs/saucectl/internal/cypress/suite    0.005s
       > ok      github.com/saucelabs/saucectl/internal/cypress/v1       0.011s
       > ok      github.com/saucelabs/saucectl/internal/espresso 0.011s
       > ok      github.com/saucelabs/saucectl/internal/flags    0.008s
       > ok      github.com/saucelabs/saucectl/internal/fpath    0.004s
       > ok      github.com/saucelabs/saucectl/internal/framework        0.004s
       > ok      github.com/saucelabs/saucectl/internal/hashio   0.005s
       > 65154c3f-9153-4d00-a4c6-8db3d19249ae
       > 22817633-01c5-4696-92c8-0eb948363267
       > 2024/09/18 12:58:52 [DEBUG] GET http://127.0.0.1:42113/v1alpha1/hosted/image/runners/run-id-1/artifacts/url
       > 2024/09/18 12:58:52 [DEBUG] GET http://127.0.0.1:45911/artifacts/run-id-1
       > 2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:36355/v1/rdc/devices/filtered?os=ANDROID
       > 2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:36355/v1/rdc/devices/filtered?os=IOS
       > --- FAIL: TestNewRequestWithContext (0.00s)
       >     --- FAIL: TestNewRequestWithContext/expect_headers (0.00s)
       >         request_test.go:43: Headers got = &{GET http://localhost HTTP/1.1 1 1 map[User-Agent:[saucectl/0.183.0]] <nil> <nil> 0 [] false localhost map[] map[] <nil> map[]   <nil> <nil> <nil> {{}} <nil> [] map[]}, want map[User-Agent:[saucectl/0.0.0+unknown]]
       > 2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:32911/rest/v1.1/info/platforms/all
       > 2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:32911/rest/v1.1/info/platforms/all
       > 2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:44655/rest/v1/DummyUser/tunnels?all=true&full=true
       > 2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:44655/rest/v1/DummyUser/tunnels?all=true&full=true
       > 2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:44655/rest/v1/DummyUser/tunnels?all=true&full=true
       > 2024/09/18 12:59:06 [DEBUG] GET http://127.0.0.1:44655/rest/v1/DummyUser/tunnels?all=true&full=true
       > FAIL
       > FAIL  github.com/saucelabs/saucectl/internal/http     14.317s
       > FAIL
       For full logs, run 'nix log /nix/store/sz1m9f2m3jpj6sn4ygq2c923sxh5qcfm-saucectl-0.183.0.drv'.
```
