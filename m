From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-java-client: drop
Date: Mon, 14 Apr 2025 21:25:40 +0000
Message-ID: <391100.c2803063434@nixpkgs.nixlore.dev>
In-Reply-To: <391100@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100#issuecomment-2803063434
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a-hold of my raspberry pi 😄
```
$ nix-build -A nixosTests.rabbitmq
(finished: waiting for unit rabbitmq.service, in 58.88 seconds)
machine: waiting for success: su -s /nix/store/sff0dw1kwr6vs7y2wghmvigl3ksyp9yj-bash-5.2p37/bin/bash rabbitmq -c "rabbitmqctl status"
machine # [   58.637903] su[1084]: Successful su for rabbitmq by root
machine # [   58.719907] su[1084]: pam_unix(su:session): session opened for user rabbitmq(uid=85) by (uid=0)
machine # [   62.798722] su[1084]: pam_unix(su:session): session closed for user rabbitmq
(finished: waiting for success: su -s /nix/store/sff0dw1kwr6vs7y2wghmvigl3ksyp9yj-bash-5.2p37/bin/bash rabbitmq -c "rabbitmqctl status", in 4.47 seconds)
machine: waiting for TCP port 15672 on localhost
machine # Connection to localhost (127.0.0.1) 15672 port [tcp/*] succeeded!
(finished: waiting for TCP port 15672 on localhost, in 0.17 seconds)
machine: waiting for success: echo Hello World | /nix/store/k9mhkbv4ssb2z3n4ak5xxp0qbasxlvin-amqpcat-1.0.0/bin/amqpcat --producer --uri=amqp://alice:dJT8isYu6t0Xb6u56rPglSj1vK51SlNVlXfwsRxw@localhost --queue test
machine # [   63.130430] rabbitmq-server[831]: 2025-04-14 21:21:11.417525+00:00 [info] <0.709.0> accepting AMQP connection 127.0.0.1:33700 -> 127.0.0.1:5672
machine # [   63.200804] rabbitmq-server[831]: 2025-04-14 21:21:11.487856+00:00 [info] <0.709.0> connection 127.0.0.1:33700 -> 127.0.0.1:5672 has a client-provided name: AMQPCat 1.0.0
machine # [   63.209764] rabbitmq-server[831]: 2025-04-14 21:21:11.494521+00:00 [info] <0.709.0> connection 127.0.0.1:33700 -> 127.0.0.1:5672 - AMQPCat 1.0.0: user 'alice' authenticated and granted access to vhost '/'
machine # [   63.272853] rabbitmq-server[831]: 2025-04-14 21:21:11.559435+00:00 [info] <0.709.0> closing AMQP connection (127.0.0.1:33700 -> 127.0.0.1:5672 - AMQPCat 1.0.0, vhost: '/', user: 'alice', duration: '142ms')
(finished: waiting for success: echo Hello World | /nix/store/k9mhkbv4ssb2z3n4ak5xxp0qbasxlvin-amqpcat-1.0.0/bin/amqpcat --producer --uri=amqp://alice:dJT8isYu6t0Xb6u56rPglSj1vK51SlNVlXfwsRxw@localhost --queue test, in 0.30 seconds)
(finished: run the VM test script, in 64.79 seconds)
test script finished in 65.01
```
