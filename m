From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 17 May 2024 22:48:03 +0000
Message-ID: <287236.c2118463282@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2118463282
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new module unfortunately causes netbird to segfault on start, except when you use the old enable option. This seems to be because `/etc/netbird/config.json` contains correct addresses for management url and admin url, while configurations with other directories will have them default to `null` which causes a segfault because url structs are not expected to be null.

Can you add tests to ensure this doesn't regress in the future?

Example configuration that fails:
```nix
  services.netbird.clients.test = {
    port = 51820;
    name = "netbird-test";
    interface = "wt-test";
    environment = {
      NB_MANAGEMENT_URL = "https://mynetbird.example.com";
    };
  };
```

```nix
2024-05-18T00:43:39+02:00 INFO client/cmd/service_controller.go:24: starting Netbird service
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x28 pc=0xf60ebd]

goroutine 13 [running]:
net/url.(*URL).Hostname(...)
	net/url/url.go:1151
github.com/netbirdio/netbird/client/internal.UpdateOldManagementURL({0x174ac80, 0xc0006a4460}, 0xc0006dab00, {0xc0000440ca, 0x21})
	github.com/netbirdio/netbird/client/internal/config.go:408 +0xfd
github.com/netbirdio/netbird/client/server.(*Server).Start(0xc00056da40)
	github.com/netbirdio/netbird/client/server/server.go:131 +0x4e5
github.com/netbirdio/netbird/client/cmd.(*program).Start.func1()
	github.com/netbirdio/netbird/client/cmd/service_controller.go:59 +0x4e6
created by github.com/netbirdio/netbird/client/cmd.(*program).Start in goroutine 1
	github.com/netbirdio/netbird/client/cmd/service_controller.go:47 +0x315
```

**EDIT:** The culprit actually seems to be related to the prestart script. If the config.json file does not exist yet, netbird will usually populate it using the correct values. But if it doesn't exist before running the pre-start script, it will be created containing only a subset of the required values, causing netbird to assume they should be unset or something.
