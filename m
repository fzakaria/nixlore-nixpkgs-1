From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromBitbucket: url escape rev
Date: Sun, 02 Mar 2025 20:07:15 +0000
Message-ID: <386460.c2692884253@nixpkgs.nixlore.dev>
In-Reply-To: <386460@nixpkgs.nixlore.dev>
References: <386460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386460#issuecomment-2692884253
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit eea6e03bbe96489fb87a5966e0444fd0478c6a1a fails on test "withEncodedWhitespace":

```
nix-build -E 'with import ./. {}; fetchFromBitbucket.tests.withEncodedWhitespace'
this derivation will be built:
  /nix/store/dw5xcbn2m3l8451vpnrmchf7jdjxw9bf-withWhitespace-salted-bw7vjqckxrdq.drv
building '/nix/store/dw5xcbn2m3l8451vpnrmchf7jdjxw9bf-withWhitespace-salted-bw7vjqckxrdq.drv'...

trying https://bitbucket.org/tetov/fetchbitbucket_tester/get/tag%20with%20encoded%20spaces.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries 
Warning: left.
[3 retries]
error: cannot download withWhitespace-salted-bw7vjqckxrdq from any mirror
error: builder for '/nix/store/dw5xcbn2m3l8451vpnrmchf7jdjxw9bf-withWhitespace-salted-bw7vjqckxrdq.drv' failed with exit code 1;
       last 19 log lines:
       >
       > trying https://bitbucket.org/tetov/fetchbitbucket_tester/get/tag%20with%20encoded%20spaces.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
       > Warning: left.
[3 retries]
       > error: cannot download withWhitespace-salted-bw7vjqckxrdq from any mirror
       For full logs, run 'nix log /nix/store/dw5xcbn2m3l8451vpnrmchf7jdjxw9bf-withWhitespace-salted-bw7vjqckxrdq.drv'.
```

Will push with fix when CI has failed.
