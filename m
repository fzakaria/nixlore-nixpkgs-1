From: "kquote03" <kquote03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After update to 23.11 audio input exhibits weird behaviour
Date: Tue, 09 Jan 2024 05:22:25 +0000
Message-ID: <275431.c1882431145@nixpkgs.nixlore.dev>
In-Reply-To: <275431@nixpkgs.nixlore.dev>
References: <275431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275431#issuecomment-1882431145
X-GitHub-Login: kquote03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here with my internal laptop microphone. It works fine with alsa (when trying to record with audacity) but anything pulse just doesn't work, and this includes recording from sinks. I thought it was a driver issue but it works fine on alsa. Idk what additional information is needed to help fix this issue tho, but here's an excerpt from journalctl -xe
```
Jan 09 09:05:51 knix pipewire-pulse[3073]: mod.protocol-pulse: client 0x5578c4085870 [Firefox]: ERROR command:-1 (invalid) tag:2085 error:25 (Input/output error)
Jan 09 09:05:52 knix pipewire-pulse[3073]: mod.protocol-pulse: client 0x5578c4085870 [Firefox]: ERROR command:-1 (invalid) tag:2092 error:25 (Input/output error)
Jan 09 09:05:53 knix pipewire-pulse[3073]: mod.protocol-pulse: client 0x5578c4085870 [Firefox]: ERROR command:-1 (invalid) tag:2099 error:25 (Input/output error)
Jan 09 09:05:54 knix pipewire-pulse[3073]: mod.protocol-pulse: client 0x5578c4085870 [Firefox]: ERROR command:-1 (invalid) tag:2106 error:25 (Input/output error)
Jan 09 09:05:55 knix pipewire-pulse[3073]: mod.protocol-pulse: client 0x5578c4085870 [Firefox]: ERROR command:-1 (invalid) tag:2113 error:25 (Input/output error)
Jan 09 09:05:56 knix pipewire-pulse[3073]: mod.protocol-pulse: client 0x5578c4085870 [Firefox]: ERROR command:-1 (invalid) tag:2120 error:25 (Input/output error)
Jan 09 09:05:56 knix pipewire[3072]: pw.core: 0x556af90cbd80: error -2 for resource 2: port_use_buffers(0:0:0) error: No such file or directory
Jan 09 09:05:56 knix pipewire[3072]: mod.client-node: 0x556af96d7090: error seq:54 -2 (port_use_buffers(0:0:0) error: No such file or directory)
Jan 09 09:05:56 knix pipewire[3072]: pw.core: 0x556af90cbd80: error -2 for resource 2: port_use_buffers(0:0:0) error: No such file or directory
Jan 09 09:05:56 knix pipewire[3072]: mod.client-node: 0x556af960e550: error seq:54 -2 (port_use_buffers(0:0:0) error: No such file or directory)
```
