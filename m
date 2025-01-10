From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 10 Jan 2025 08:31:20 +0000
Message-ID: <372170.c2582051765@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2582051765
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> units

This feature isn't really about systemd units. For instance, the `process` options are applicable to any init system or process supervisor, and it is possible to write modular services that support all such systems (by sticking to portable options) or supporting specific systems by feature testing (`config = ... // optionalAttrs (options?systemd) ...;` or other, nicer mechanisms).
Similarly, `assertions` and `warnings` are a configuration management facility that goes beyond systemd, but more significantly, so are the [capabilities listed](https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2578436433) by @aanderse.
