From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycelium: 0.6.0 -> 0.6.1
Date: Sat, 24 May 2025 08:52:40 +0000
Message-ID: <410367.c2906644682@nixpkgs.nixlore.dev>
In-Reply-To: <410367@nixpkgs.nixlore.dev>
References: <410367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410367#issuecomment-2906644682
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, added a bit of sleeping and some more peer listing for debugging purposes, and the test succeeds:
```
peer1: waiting for unit mycelium.service
peer1: (finished: waiting for unit mycelium.service, in 0.03 seconds)
peer2: waiting for unit mycelium.service
peer2: (finished: waiting for unit mycelium.service, in 0.02 seconds)
peer1: must succeed: mycelium peers list >&2
peer1 # +----------+-------------------+--------+------------+----------+----------+------------+-----------------+
peer1 # | Protocol | Socket            | Type   | Connection | Rx total | Tx total | Discovered | Last connection |
peer1 # +----------+-------------------+--------+------------+----------+----------+------------+-----------------+
peer1 # | Tcp      | 192.168.1.12:9651 | Static | Alive      | 0.00 B   | 0.00 B   | 0s         | 0s              |
peer1 # +----------+-------------------+--------+------------+----------+----------+------------+-----------------+
peer1 # | Quic     | 192.168.1.12:9651 | Static | Alive      | 0.00 B   | 0.00 B   | 0s         | 0s              |
peer1 # +----------+-------------------+--------+------------+----------+----------+------------+-----------------+
peer1: (finished: must succeed: mycelium peers list >&2, in 0.02 seconds)
peer2: must succeed: mycelium peers list >&2
peer2 # +----------+---------------------------------+--------------------+------------+----------+----------+------------+-----------------+
peer2 # | Protocol | Socket                          | Type               | Connection | Rx total | Tx total | Discovered | Last connection |
peer2 # +----------+---------------------------------+--------------------+------------+----------+----------+------------+-----------------+
peer2 # | Tcp      | [::ffff:192.168.1.11]:44386     | Inbound            | Alive      | 0.00 B   | 0.00 B   | 0s         | 0s              |
peer2 # +----------+---------------------------------+--------------------+------------+----------+----------+------------+-----------------+
peer2 # | Tcp      | [fe80::5054:ff:fe12:101%3]:9651 | LinkLocalDiscovery | Dead       | 0.00 B   | 0.00 B   | 0s         | Never connected |
peer2 # +----------+---------------------------------+--------------------+------------+----------+----------+------------+-----------------+
peer2: (finished: must succeed: mycelium peers list >&2, in 0.03 seconds)
peer1: must succeed: sleep 2
peer1: (finished: must succeed: sleep 2, in 2.01 seconds)
peer1: must succeed: mycelium peers list >&2
peer1 # +----------+-------------------+--------+------------+----------+----------+------------+-----------------+
peer1 # | Protocol | Socket            | Type   | Connection | Rx total | Tx total | Discovered | Last connection |
peer1 # +----------+-------------------+--------+------------+----------+----------+------------+-----------------+
peer1 # | Tcp      | 192.168.1.12:9651 | Static | Alive      | 0.00 B   | 0.00 B   | 2s         | 2s              |
peer1 # +----------+-------------------+--------+------------+----------+----------+------------+-----------------+
peer1 # | Quic     | 192.168.1.12:9651 | Static | Alive      | 0.00 B   | 0.00 B   | 2s         | 2s              |
peer1 # +----------+-------------------+--------+------------+----------+----------+------------+-----------------+
peer1: (finished: must succeed: mycelium peers list >&2, in 0.02 seconds)
peer2: must succeed: mycelium peers list >&2
peer2 # +----------+---------------------------------+--------------------+------------+----------+----------+------------+-----------------+
peer2 # | Protocol | Socket                          | Type               | Connection | Rx total | Tx total | Discovered | Last connection |
peer2 # +----------+---------------------------------+--------------------+------------+----------+----------+------------+-----------------+
peer2 # | Tcp      | [::ffff:192.168.1.11]:44386     | Inbound            | Alive      | 0.00 B   | 0.00 B   | 2s         | 2s              |
peer2 # +----------+---------------------------------+--------------------+------------+----------+----------+------------+-----------------+
peer2 # | Tcp      | [fe80::5054:ff:fe12:101%3]:9651 | LinkLocalDiscovery | Dead       | 0.00 B   | 0.00 B   | 2s         | Never connected |
peer2 # +----------+---------------------------------+--------------------+------------+----------+----------+------------+-----------------+
peer2: (finished: must succeed: mycelium peers list >&2, in 0.02 seconds)
peer1: must succeed: mycelium peers list | grep 192.168.1.12
peer1: (finished: must succeed: mycelium peers list | grep 192.168.1.12, in 0.01 seconds)
peer2: must succeed: mycelium peers list | grep 192.168.1.11
peer2: (finished: must succeed: mycelium peers list | grep 192.168.1.11, in 0.01 seconds)
peer1: must succeed: ping -c5 5b6:6776:fee0:c1f3:db00:b6a8:d013:d38f
peer2 # [   14.563222] mycelium[918]: 2025-05-24T08:49:02.315900Z  INFO mycelium::peer_manager: Accepted new inbound quic peer remote=[::ffff:192.168.1.11]:9651
peer1 # [   14.674478] mycelium[1000]: 2025-05-24T08:49:02.389093Z  INFO mycelium::router: Acquired route subnet=5b6:6776:fee0:c1f3::/64 peer="TCP 192.168.1.11:44386 <-> 192.168.1.12:9651"
peer2 # [   14.564430] mycelium[918]: 2025-05-24T08:49:02.315930Z  INFO add_peer: mycelium::peer_manager: Added new peer peer.endpoint=Quic [::ffff:192.168.1.11]:9651
peer2 # [   14.664769] mycelium[918]: 2025-05-24T08:49:02.417730Z  INFO mycelium::router: Acquired route subnet=538:f40f:1c51:9bd9::/64 peer="TCP [::ffff:192.168.1.12]:9651 <-> [::ffff:192.168.1.11]:44386"
peer2 # [   15.184170] mycelium[918]: 2025-05-24T08:49:02.937087Z  INFO connect_peer: mycelium::peer_manager: Connected to new peer endpoint.proto=Tcp endpoint.address=[fe80::5054:ff:fe12:101%3]:9651
peer1 # [   15.295158] mycelium[1000]: 2025-05-24T08:49:03.009832Z  INFO mycelium::peer_manager: Accepted new inbound peer
peer1 # [   15.296633] mycelium[1000]: 2025-05-24T08:49:03.011353Z  INFO add_peer: mycelium::peer_manager: Added new peer peer.endpoint=Tcp [fe80::5054:ff:fe12:102%3]:56926
peer1: (finished: must succeed: ping -c5 5b6:6776:fee0:c1f3:db00:b6a8:d013:d38f, in 4.03 seconds)
peer2: must succeed: ping -c5 538:f40f:1c51:9bd9:9569:d3f6:d0a1:b2df
peer2: (finished: must succeed: ping -c5 538:f40f:1c51:9bd9:9569:d3f6:d0a1:b2df, in 4.08 seconds)
(finished: run the VM test script, in 23.26 seconds)
test script finished in 23.33s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12)
kill machine (pid 33)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
```
I guess we can restructure the test to try to pinging the IP first, be a bit more graceful, and then peek at the peer list, rather than immediately assuming we see the other node it in the peer list right after startup.
