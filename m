From: "gray-heron" <gray-heron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Proposal for changes to NAT.
Date: Mon, 08 Jan 2024 16:54:24 +0000
Message-ID: <279629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279629
X-GitHub-Login: gray-heron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Background

Recently I've been testing NixOS' NAT feature extensively, and found three surprising quirks to its behavior, one of which I find concerning.

I submit a draft of changes to the NAT integration test to cover those quirks, and check against behavior I find unreasonable. If maintainers agree with this proposal, I will proceed to implement changes to the actual NAT module to make this new test pass.

## 1. NAT affects all interfaces.

As currently implemented, turning on NAT enables indiscriminate traffic forwarding between _all_ interfaces on the nat-enabled machine in all directions. In particular this allows to:
 - reach resources "behind" NAT from the externalNetwork,
 - reach services hosted on uninvolved interfaces from the externalNetwork (uninvolved meaning unspecified at all in the NAT configuration),
 - reach any machine connected to the nat-enabled machine from any network connected to nat-enabled machine.

The new test checks against those in many places, see line 177.

## 2. DNAT overrides source IP address.

The rules to capture packets intended for `loopbackIPs` are so wide they capture "normal" traffic from the `externalInterface` indented for DNAT. In the end, the packets get routed to the correct destination, but because the source IP is being set to `externalIP`, the listening service cannot identify what is coming from where, which is oftentimes useful for i.e. blacklisting.

See new check `client.succeed("check-last-clients-ip ${serverIp}")`.

A side question: why does the `loopbackIP` option even exist -- as in why aren't all forwards loopbacked by default? Is there any reasonable use case for routing traffic from the outside differently than from the inside... but only the forwarded ports?

## 3. DNAT captures traffic on all IPs even if `externalIP` was specified.

[networking.nat.externalIP](https://search.nixos.org/options?channel=23.05&size=50&sort=relevance&type=packages&query=externalIP) option allows to specify the exact external address to be used for NAT. This is particularly useful, if there are multiple IP addresses associated with one `networking.nat.externalInterface`.

However, as currently implmented, even if `externalIP` was set, packets destined for other IP addresses on the `externalInterface` would still be captured, making it impossible to host services bound to IP addresses not meant for NAT.

See new check `server.succeed('[[ 'curl http://${routerAlternativeExternalIp}:8080' == "router" ]]')`.

There was a pull request about this https://github.com/NixOS/nixpkgs/pull/254025, it was closed for... unrelated reasons. 

The question was if this isn't too obscure to warrant changes to the configuration semantics. I think if we agree on the points above, this question becomes irrelevant.


I'm looking forward to a feedback.

@samhug @mkg20001 @duament @wegank

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279629
base-commit: 9e479b2d9ba4b75258ae61fd4572f8057640d67d
