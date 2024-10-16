From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 16 Oct 2024 16:29:12 +0000
Message-ID: <326372.rc1803448138@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1803448138
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,258 @@
> [...]
> +        MemoryDenyWriteExecute = true;
> +
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@resources"
> +          "~@privileged"
> +        ];
> +        SystemCallArchitectures = "native";

Note that for me, when using this module imported as `unstable` into NixOS 24.05, `gotenberg` crashes with `SIGSYS`:

```
Started Gotenberg API server.
gotenberg.service: Main process exited, code=dumped, status=31/SYS
```

Of course it might be due to my backport, but not sure what the difference would be.

I see

```
kernel: audit: type=1326 audit(1729094920.959:2): auid=4294967295 uid=61254 gid=61254 ses=4294967295 subj=kernel pid=3469490 comm=".gotenberg-wrap" exe="/nix/store/ny6ni5yyj4fy95hf9vsj6xk7nalgjcv0-gotenberg-8.8.1/bin/.gotenberg-wrapped" sig=31 arch=c000003e syscall=160 compat=0 ip=0x407d2e code=0x80000000
```

Looks like syscall 160 is `setrlimit()`.

That's forbidden by `"~@resources"`, is that intended?
