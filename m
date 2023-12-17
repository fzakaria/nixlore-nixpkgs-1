From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen-guest-agent: init at 0.3.0
Date: Sun, 17 Dec 2023 16:06:46 +0000
Message-ID: <272966.c1859211633@nixpkgs.nixlore.dev>
In-Reply-To: <272966@nixpkgs.nixlore.dev>
References: <272966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272966#issuecomment-1859211633
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds noted (thank you!), it's now split into two commits.

I have tested it locally, on a machine running `xcp-ng 8.3 beta 1`, within a NixOS `24.05.20231216.7d69298` guest.

In Xen Orchestra it shows the agent string as `Management agent 1.0.0-proto-0.3.0 detected`, and it properly reports everything:
- OS name
- OS kernel
- CPU/Memory/Network/Disk stats
- IP address

Which is an improvement over the old `xe-guest-utilities` agent which did not report the IP address and and lists itself as `Management agent version	@PRODUCT_MAJOR_VERSION@.@PRODUCT_MINOR_VERSION@.@PRODUCT_MICRO_VERSION@-@NUMERIC_BUILD_NUMBER@`

This is the log of `sudo ./result/bin/xen-guest-agent --stderr --loglevel debug`:
```
[2023-12-17T15:54:36Z INFO  xenstore_rs::libxenstore] Loading libxenstore.so.3.0
[2023-12-17T15:54:36Z DEBUG os_info::imp::lsb_release] lsb_release command failed with Os { code: 2, kind: NotFound, message: "No such file or directory" }
[2023-12-17T15:54:36Z DEBUG netlink_proto::handle] handle: forwarding new request to connection
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] reading incoming messages
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] forwarding unsolicited messages to the connection handle
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] forwaring responses to previous requests to the connection handle
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] handling requests
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] sending messages
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] reading incoming messages
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 1, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 1, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 1, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 1, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 1, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 1, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 1, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 1, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 1, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] forwarding unsolicited messages to the connection handle
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] forwaring responses to previous requests to the connection handle
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] handling requests
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] sending messages
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::vif_detect] reading /sys/class/net/lo/device/devtype: No such file or directory (os error 2)
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::collector_net] NewLink(RefCell { value: NetInterface { index: 1, name: "lo", toolstack_iface: None } } Some("00:00:00:00:00:00"))
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::collector_net] NewLink(RefCell { value: NetInterface { index: 2, name: "enX0", toolstack_iface: Vif(0) } } Some("ee:7d:f4:9b:22:f1"))
[2023-12-17T15:54:36Z DEBUG netlink_proto::handle] handle: forwarding new request to connection
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] reading incoming messages
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] forwarding unsolicited messages to the connection handle
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] forwaring responses to previous requests to the connection handle
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] handling requests
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] sending messages
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] reading incoming messages
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 2, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 2, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 2, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 2, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 2, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 2, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling messages (request id = RequestId { sequence_number: 2, port: 0 })
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::protocol::protocol] done handling response to request RequestId { sequence_number: 2, port: 0 }
[2023-12-17T15:54:36Z DEBUG netlink_proto::codecs] NetlinkCodec: decoding next message
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] forwarding unsolicited messages to the connection handle
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] forwaring responses to previous requests to the connection handle
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] handling requests
[2023-12-17T15:54:36Z DEBUG netlink_proto::connection] sending messages
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::collector_net] NewAddress(RefCell { value: NetInterface { index: 1, name: "lo", toolstack_iface: None } } 127.0.0.1)
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::collector_net] NewAddress(RefCell { value: NetInterface { index: 2, name: "enX0", toolstack_iface: Vif(0) } } 192.168.0.154)
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::collector_net] NewAddress(RefCell { value: NetInterface { index: 2, name: "enX0", toolstack_iface: Vif(0) } } 192.168.0.161)
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::collector_net] NewAddress(RefCell { value: NetInterface { index: 1, name: "lo", toolstack_iface: None } } ::1)
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::collector_net] NewAddress(RefCell { value: NetInterface { index: 2, name: "enX0", toolstack_iface: Vif(0) } } fe80::ec7d:f4ff:fe9b:22f1)
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::collector_net] NewAddress(RefCell { value: NetInterface { index: 2, name: "enX0", toolstack_iface: Vif(0) } } fe80::66e4:ee26:23b3:16b5)
[2023-12-17T15:54:36Z DEBUG xen_guest_agent::xenstore_schema_std] AddMac not applied
```
