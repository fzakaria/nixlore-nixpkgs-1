From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Wed, 21 Feb 2024 10:43:16 +0000
Message-ID: <286125.c1956370973@nixpkgs.nixlore.dev>
In-Reply-To: <286125@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#issuecomment-1956370973
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar pinging you in your capacity as the maintainer of the tensorflow package. When I try to create an environment in which both `torch` and `tensorflow` are present, I get:

```
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'tensorboard': 
        tensorboard 2.15.1 (/nix/store/14gikl62hxwdqdwhfndahr8x71arbj92-python3.11-tensorboard-2.15.1/lib/python3.11/site-packages/tensorboard-2.15.1.dist-info)
        tensorboard 2.15.1 (/nix/store/v9yv7sgvkgmm0dgdgl038bdsk43cggjy-python3.11-tensorboard-2.15.1/lib/python3.11/site-packages/tensorboard-2.15.1.dist-info)
Found duplicated packages in closure for dependency 'protobuf': 
        protobuf 4.24.4 (/nix/store/m61dvbg0ncrf08mghn4n3r9x4cyq7dgq-python3.11-protobuf-4.24.4/lib/python3.11/site-packages/protobuf-4.24.4.dist-info)
        protobuf 4.21.12 (/nix/store/vkdvmsjz81x2xlws8qnkw4dqg51d2l8r-python3.11-protobuf-4.21.12/lib/python3.11/site-packages/protobuf-4.21.12.dist-info)
Found duplicated packages in closure for dependency 'grpcio': 
        grpcio 1.60.1 (/nix/store/ccx0r2jzx5wxsp2dqa9a35l8amlspdvl-python3.11-grpcio-1.60.1/lib/python3.11/site-packages/grpcio-1.60.1.dist-info)
        grpcio 1.60.1 (/nix/store/asq5z2xncj4wp8k10igqlc99a2smmyax-python3.11-grpcio-1.60.1/lib/python3.11/site-packages/grpcio-1.60.1.dist-info)
Found duplicated packages in closure for dependency 'tensorboard_plugin_profile': 
        tensorboard_plugin_profile 2.11.1 (/nix/store/b84ndcxxald19yj2yy1sqbzd68cdvfg5-python3.11-tensorboard_plugin_profile-2.11.1/lib/python3.11/site-packages/tensorboard_plugin_profile-2.11.1.dist-info)
        tensorboard_plugin_profile 2.11.1 (/nix/store/m5m47mw6gk7n55k8yz709n7r4ybdy1rd-python3.11-tensorboard_plugin_profile-2.11.1/lib/python3.11/site-packages/tensorboard_plugin_profile-2.11.1.dist-info)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```

One possibility would be, I believe, to disable tensorboard support in `tensorflow`. However, this causes a massive rebuild that needs more RAM than my machine provides.

What is your take on this? Is this a common problem? Would it be possible to solve it? Or would be disabling tensorboard support the way to go?

Many thanks in advance - your help is highly appreciated.
