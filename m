From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-dnscollector: init package
Date: Fri, 01 Nov 2024 12:49:40 +0000
Message-ID: <351194.c2451821034@nixpkgs.nixlore.dev>
In-Reply-To: <351194@nixpkgs.nixlore.dev>
References: <351194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351194#issuecomment-2451821034
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange So I've a change, including a test. But I'm currently unsure on how to execute the test I've created. Could you provide some assistance/linkage to docs please?

I am on mobile right now.
But for the version test you either want to use <https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion> or <https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook>.

If you add `testers.testVersion` to `passthru.tests` just like in the example fron the manual, you can use `nix-build -A go-dnscollector.passthru.tests` or just `nix-build -A go-dnscollector.tests`.

And in case you opt for the `versionCheckHook` it will be part of `nix-build -A go-dnscollector`.

For the `ldflags` you can look at other prometheus exporters. E.g. https://github.com/NixOS/nixpkgs/blob/b320b56ad0f4c2d2c6e100e8c868c7c2bf31eff0/pkgs/servers/monitoring/prometheus/systemd-exporter.nix#L19-L23 or using `let in` https://github.com/NixOS/nixpkgs/blob/7148776f8697fd2591951fa0bda3a7e5d7cc8eff/pkgs/servers/monitoring/prometheus/sql-exporter.nix#L16-L24

Hope that helps^^
