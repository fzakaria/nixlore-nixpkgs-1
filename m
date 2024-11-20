From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Wed, 20 Nov 2024 12:38:44 +0000
Message-ID: <350645.r2448507713@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#pullrequestreview-2448507713
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding this package! Will try to get this one going on my server soon. NixOS tests pass great over here:

```
machine # [   15.049274] pds[678]: {"level":30,"time":1732105394817,"pid":678,"hostname":"machine","name":"pds","msg":"pds has started"}
machine # Connection to localhost (::1) 3000 port [tcp/hbci] succeeded!
(finished: waiting for TCP port 3000 on localhost, in 8.45 seconds)
machine: must succeed: curl --fail http://localhost:3000
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0100   126  100   126    0     0   3225      0 --:--:-- --:--:-- --:--:--  3315
machine # [   15.506217] pds[678]: {"level":30,"time":1732105395277,"pid":678,"hostname":"machine","name":"pds","req":{"id":1,"method":"GET","url":"/","query":{},"params":{},"headers":{"host":"localhost:3000","user-agent":"curl/8.9.1","accept":"*/*"}},"res":{"statusCode":200,"headers":{"x-powered-by":"Express","access-control-allow-origin":"*","content-type":"text/plain; charset=utf-8","content-length":"126","etag":"W/\"7e-C50AgQ7AuBQjeM2dkCzR3UHaUSc\"","vary":"Accept-Encoding"}},"responseTime":19,"msg":"request completed"}
(finished: must succeed: curl --fail http://localhost:3000, in 0.11 seconds)
(finished: run the VM test script, in 16.20 seconds)
test script finished in 16.26s
cleanup
kill machine (pid 915452)
qemu-kvm: terminating on signal 15 from pid 905452 (/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/bin/python3.12)
kill vlan (pid 915450)
(finished: cleanup, in 0.01 seconds)
```

@t4ccer I'm happy to help be a maintainer on this one if you want help!

@pyrox0 Do you have any thoughts on how to organize all the various bluesky services that will end up using the same build logic? I spent some time reworking the `atproto-goat` package to build all the upstream bluesky packages in the Go code (due to upstream's language specific monorepos such as https://github.com/bluesky-social/indigo/). Don't know what this group thinks about how to approach packaging the entire ecosystem - there's going to be lots of code duplication and rebuilding for users who want to build the entire fleet of bluesky packages / services. On the other hand, folks who just want to build one of the bluesky packages (either in the Go code, or the Node code) might want things separate into discrete packages. Happy to start a separate discussion if folks have thoughts.
