From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking between docker containers fails unless ~~firewall~~ checkReversePath is disabled
Date: Tue, 28 May 2024 20:09:55 +0000
Message-ID: <298165.c2136024355@nixpkgs.nixlore.dev>
In-Reply-To: <298165@nixpkgs.nixlore.dev>
References: <298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298165#issuecomment-2136024355
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, from my tests, the issue is not that container-to-container communication is broken, but rather that the firewall drops _forwarded_ packets. This causes problems with [kind](https://kind.sigs.k8s.io/) (e.g. https://github.com/kubernetes-sigs/kind/issues/3443) and other projects that that expect containers to act as gateways.

Here's a complete reproduction you can run in a single terminal:
```sh
# Setup a new Docker network so that we can resolve the container name to an IP address.
docker network create nixos-test
# Create a container named `one` and configure it to response to the additional IP address 10.5.0.1.
docker run --rm -d --net nixos-test --cap-add NET_ADMIN --name one alpine sh -c 'ip a add dev eth0 10.5.0.1; tail -f /dev/null'
# Create a container named `two`, configure it to route packets to 10.5.0.1 via `one`, and ping 10.5.0.1.
docker run --rm -it --name two --net nixos-test --cap-add NET_ADMIN alpine sh -c 'ip route add 10.5.0.1 via $(nslookup one | tail -n 2 | head -n1 | cut -f2 -d" "); ping 10.5.0.1'
```

If the NixOS firewall is enabled, then `ping` will show no output. If you leave the command running and disable the firewall, then `ping` will produce regular output.

To cleanup the test:
```shell
docker kill one two
docker network rm nixos-test
```
