From: "mab-on" <mab-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option request: a new formal set for firewall rules
Date: Wed, 01 Nov 2023 14:50:24 +0000
Message-ID: <264829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264829
X-GitHub-Login: mab-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Existing options to open ports (like networking.firewall.allowedTCPPorts) are very handy but lack some features, that need to be implemented in a much more less formal way using e.g. networking.firewall.extraCommands.
Here is one (and not only) such an example: https://discourse.nixos.org/t/open-firewall-ports-only-towards-local-network/13037/2

It would be nice to have an option, that can accommodate a more richfull ruleset than only the port number

**example A:**
```
networking.firewall.allowed = [
  { proto = "tcp";  source = "192.168.1.0/24";  port = 6600; } 
  { proto = "udp";  source = "192.168.1.0/24" ; port = { from = 1714; to = 1764; }; } 
];
```I am not sure how dynamically the types of the option-values can be. if one attribute could be easily implemented to be of more than one type (e.g. "port" in example A), then i think the following **Option Template** could be very powerful for defining firewall rules:
```
{
 proto = < string | []string >
 source = < string | []string >
 port = < uin16 | []uint16 |  typeof allowedTCPPortRanges | typeof []allowedTCPPortRanges >
}
```which could enable the following **example B**:
```
networking.firewall.allowed = [
  { proto = ["tcp"  ""udp"];  source = ["192.168.1.0/24" "10.10.10.0/24" ] ; port = [ 6600  { from = 1714; to = 1764; } } 
];
```I hope i could express the request well and thank all of you very much for keeping up the awesome work :heart:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264829
